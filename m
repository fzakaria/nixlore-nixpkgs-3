From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase to 1.0.33
Date: Fri, 06 Oct 2017 00:52:10 +0000
Message-ID: <30098.c334630946@nixpkgs.nixlore.dev>
In-Reply-To: <30098@nixpkgs.nixlore.dev>
References: <30098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30098#issuecomment-334630946
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I am running on my machine:
https://github.com/carlsverre/nixpkgs/tree/stained

This is my config:
https://github.com/carlsverre/nixos-configuration

After running `sudo systemctl --user restart kbfs` I see this:
```
~/dev/config $ systemctl --user status kbfs                                                                                                             master
● kbfs.service - Keybase File System
   Loaded: loaded (/nix/store/cb2mm0dckjvi4ybv0jjp2yxfsighxrxq-unit-kbfs.service/kbfs.service; static; vendor preset: enabled)
   Active: active (running) since Thu 2017-10-05 17:50:42 PDT; 29s ago
  Process: 21204 ExecStopPost=/run/wrappers/bin/fusermount -u /keybase (code=exited, status=0/SUCCESS)
  Process: 21207 ExecStartPre=/nix/store/d4yib20lqn7krrqmm0wwbwjxjfa78xqp-coreutils-8.28/bin/mkdir -p /keybase (code=exited, status=0/SUCCESS)
 Main PID: 21209 (kbfsfuse)
   CGroup: /user.slice/user-1000.slice/user@1000.service/kbfs.service
           └─21209 /nix/store/6g8hwyn0k2mzy1h4d8c4jgq88ygxvyq9-kbfs-20171004.70800d-bin/bin/kbfsfuse -label kbfs -mount-type normal /keybase

Oct 05 17:50:44 stained kbfsfuse[21209]: github.com/keybase/kbfs/libkbfs.InitWithLogPrefix.func2
Oct 05 17:50:44 stained kbfsfuse[21209]:         /tmp/nix-build-kbfs-20171004.70800d.drv-0/go/src/github.com/keybase/kbfs/libkbfs/init.go:495
Oct 05 17:50:44 stained kbfsfuse[21209]: runtime.goexit
Oct 05 17:50:44 stained kbfsfuse[21209]:         /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-go-1.9/share/go/src/runtime/asm_amd64.s:2337
Oct 05 17:50:44 stained kbfsfuse[21209]: 2017-10-05T17:50:44.617707-07:00 ▶ [INFO kbfs start.go:38] 003 Mounting the filesystem was a success
```

And I confirmed that kbfs is working.  Check on your service configuration and compare it to mine.
https://github.com/carlsverre/nixos-configuration/blob/master/stained/services.nix#L20
