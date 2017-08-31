From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZnapZend doesn't start
Date: Thu, 31 Aug 2017 08:54:06 +0000
Message-ID: <27471.c326233520@nixpkgs.nixlore.dev>
In-Reply-To: <27471@nixpkgs.nixlore.dev>
References: <27471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27471#issuecomment-326233520
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce that on master:

```
● znapzend.service - ZnapZend - ZFS Backup System
   Loaded: loaded (/nix/store/sxapwangwkqs0w9v1qfjy0m6jskg12vh-unit-znapzend.service/znapzend.service; enabled; vendor preset: enabled)
   Active: active (running) since Thu 2017-08-31 09:53:10 BST; 21s ago
 Main PID: 13071 (znapzend)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/znapzend.service
           └─13071 /nix/store/vmgc26w7k96wsdiwczif158873ylp7g4-perl-5.24.1/bin/perl -I/nix/store/9g5p34q9pbzrhdrzf8dnq6m3gl4ncwdx-perl-Test-Ha /nix/store/lfma1ja8847097ml70p
Aug 31 09:53:10 turingmachine systemd[1]: Started ZnapZend - ZFS Backup System.
Aug 31 09:53:10 turingmachine znapzend[13071]: znapzend (PID=13071) starting up ...
Aug 31 09:53:10 turingmachine znapzend[13071]: refreshing backup plans...
Aug 31 09:53:10 turingmachine znapzend[13071]: No backup set defined or enabled, yet. run 'znapzendzetup' to setup znapzend
Aug 31 09:53:10 turingmachine znapzend[13071]: znapzend (PID=13071) initialized -- resuming normal operations.
```

Also other people seem to use this service.
