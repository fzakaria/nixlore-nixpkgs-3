From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: expose control socket
Date: Tue, 17 Apr 2018 14:51:25 +0000
Message-ID: <37827.c382021566@nixpkgs.nixlore.dev>
In-Reply-To: <37827@nixpkgs.nixlore.dev>
References: <37827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37827#issuecomment-382021566
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting
```
tor.service: Failed to set up mount namespacing: No such file or directory
tor.service: Failed at step NAMESPACE spawning /nix/store/a9xirkmx8vvw27v7vmdmqckps15c4r0c-unit-script/bin/tor-pre-start: No such file or directory
```
after upgrading to the latest unstable channel.

I'm not sure what's causing it, but shouldn't we use `RuntimeDir` and `StateDirectory` for creating the directories? See https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=.
