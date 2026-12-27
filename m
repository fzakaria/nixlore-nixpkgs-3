From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Sun, 27 Dec 2026 13:34:06 +0000
Message-ID: <590318.c8121553269@nixpkgs.nixlore.dev>
In-Reply-To: <590318@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318#issuecomment-8121553269
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227133406.Dy7iZjFcPByf00aPLmSCvk0x3nC8EsMnjL3BJKoVXic@z>

@flokli I tried socket activating `nsncd` in a VM test. It doesn't work as is, but it does with a few changes. The naive version makes every `nsncd` start take about 20 seconds. Before exec, systemd's executor resolves `User=nscd` with `getpwnam()` which glibc sends to the `nsncd` socket. systemd is holding that socket to the start that's in progress, so the lookup only returns after glibc times out twice. From the debug log:

```
[54.87] nscd.service: Changed dead -> start
[64.86] nscd.service: Trying to enqueue job nscd.service/start/replace
[74.94] nscd.service: User lookup succeeded: uid=61438 gid=61438
[75.06] nscd.service: Executing: .../bin/nsncd
```

Setting a numeric user does not avoid it because systemd still calls `getpwuid()`. And `DynamicUser` also does not work because it checks for a static user with `getpwnam()` first. Every lookup made in that window waits as well. So boot goes from 10 seconds to about 50 seconds of user space which is pretty bad.

This seems to be the same deadlock from [twosigma/nsncd#9](https://github.com/twosigma/nsncd/issues/9). https://github.com/systemd/systemd/pull/30360 does not solve it because it removes `nscd` support from PID1, but not from the executor which actually starts the process.

There is a way around it, though, which I think is a surefire way forward:

1. Start `nsncd` as root, where systemd does not require nss at all and take a socket from systemd using `sd_notify::listen_fds()`. Then drop to the `nscd` user. The best thing (for me, I was looking at the codebase for the first time) was that its own lookup doesn't touch the socket since `nsncd` disables internal `nscd` use at startup.
2. (This was an unexpected step, took me some digging to find this) Set `AmbientCapabilities=CAP_SETUID CAP_SETGID`, because with `NoNewPrivileges` + `RestrictSUIDSGID` systemd drops `CAP_SETUID` before exec unless it's ambient. Both are cleared once nsncd switches user.
3. `stopIfChanged = false` on `nsncd.service`, so the switch restarts it in place and leaves the socket alone.

I asked Claude to test this in a VM and got this:

|                                             | master         | socket-activated |
|---------------------------------------------|----------------|------------------|
| nscd start                                  | 0.1s           | 0.04s            |
| nix-daemon restarted while nscd is stopped  | refused        | ok               |
| switch restarting both, 4 rounds            | refused in 1–3 | ok, socket kept  |
| dynamic-user lookups during 5 nscd restarts | 21/600 failed  | 1/600 failed     |

The one failure left seems to be a request which `nsncd` got while it got a `sigterm`. It seems to exit without finishing in-flight requests.

I'd like to send a patch to nsncd upstream first. It should be a small enough patch which adds socket activation, start as root and then drop privileges, and finally graceful shutdown as well. Once that's accepted, then I'd like to change the module here. I could either close this PR, or keep it to solve glibc `nscd` users as well. What do you think?
