From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/zerotier:_binds_to_network-online.target_?= =?utf-8?q?to_avoid_the_1m30s_=E2=80=A6?=
Date: Wed, 27 Nov 2019 13:13:48 +0000
Message-ID: <49423.c559082096@nixpkgs.nixlore.dev>
In-Reply-To: <49423@nixpkgs.nixlore.dev>
References: <49423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49423#issuecomment-559082096
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still happens sometimes to me:

```
Nov 27 13:52:18 no1 zerotier-one[1232]: sendto: Network is unreachable
Nov 27 13:55:36 no1 systemd[1]: Stopping ZeroTierOne...
Nov 27 13:57:06 no1 systemd[1]: zerotierone.service: State 'stop-sigterm' timed out. Killing.
Nov 27 13:57:06 no1 systemd[1]: zerotierone.service: Killing process 1232 (zerotier-one) with signal SIGKILL.
Nov 27 13:57:06 no1 systemd[1]: zerotierone.service: Main process exited, code=killed, status=9/KILL
Nov 27 13:57:06 no1 systemd[1]: zerotierone.service: Failed with result 'timeout'.
Nov 27 13:57:06 no1 systemd[1]: Stopped ZeroTierOne.
Nov 27 13:57:06 no1 systemd[1]: zerotierone.service: Consumed 1min 30.271s CPU time, no IP traffic.
```

I think the core issue is when the network is down, ZeroTier can go into a CPU loop and ignore the signals.
