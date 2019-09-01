From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sun, 01 Sep 2019 12:42:34 +0000
Message-ID: <67845.c526915818@nixpkgs.nixlore.dev>
In-Reply-To: <67845@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#issuecomment-526915818
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti by looking at the nixos test logs, I still see the following two warnings:

```
machine# [    7.105380] redis[657]: WARNING: The TCP backlog setting of 511 cannot be enforced because /proc/sys/net/core/somaxconn is set to the lower value of 128.
machine# [    7.111772] redis[657]: WARNING overcommit_memory is set to 0! Background save may fail under low memory condition. To fix this issue add 'vm.overcommit_memory = 1' to /etc/sysctl.conf and then reboot or run the command 'sysctl vm.overcommit_memory=1' for this to take effect.
```

Can you comment on the two options? Should we set these aswell?
