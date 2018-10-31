From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Wed, 31 Oct 2018 15:57:33 +0000
Message-ID: <49415.c434743382@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-434743382
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further research:

**What is certain, is that whatever caused the `Job canceled for consul.service`,  caused the service to not stop**

_edit_: Scrap this part below. I just realised that in the logs that _failed_ to have `Stopping consul...` consul
didn't exit with a non-zero exit code

`SIGTERM` causes a `consul server` to exit with exit code `1`, which (I think?) could trigger the `Restart` , and thus a race condition occurs between `systemctl stop` and `Restart`, causing the stop job to be canceled.
Though I am a bit skeptical about this hypothesis, since you don't have `Stopping consul.service ...` in your logs.
```
$ nix run nixpkgs.consul
$ consul agent -data-dir /tmp/consul -server=true &
$ pkill -TERM consul
    2018/10/31 16:54:40 [INFO] Exit code:  1
```
Whilst non-servers gracefully exit on `SIGTERM`:
```
$ consul agent -data-dir /tmp/consul -server=false &
$ pkill -TERM consul
    2018/10/31 16:54:40 [INFO] Exit code:  0
```
I think the fix here is to make the the systemd unit send `SIGINT` instead of `SIGTERM`, as advised here: https://www.consul.io/docs/agent/basics.html#stopping-an-agent

This should fix the race condition occuring.

I haven't been able to trigger the race condition though, so I might be wrong.  on my local machine `systemctl stop consul` works fine ,even in `-server` mode.
