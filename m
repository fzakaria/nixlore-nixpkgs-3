From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Sun, 24 May 2026 16:54:33 +0000
Message-ID: <15516.c4529398993@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-4529398993
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code configures `/etc/lvm/lvm.conf` with absolute paths to these tools, so it'll look something like this, in the resulting system:
```
global/thin_check_executable = /nix/store/c2hjapacwhx6x2765bg5ykspa2iryc4n-thin-provisioning-tools-1.3.0/bin/thin_check
global/thin_dump_executable = /nix/store/c2hjapacwhx6x2765bg5ykspa2iryc4n-thin-provisioning-tools-1.3.0/bin/thin_dump
global/thin_repair_executable = /nix/store/c2hjapacwhx6x2765bg5ykspa2iryc4n-thin-provisioning-tools-1.3.0/bin/thin_repair
global/cache_check_executable = /nix/store/c2hjapacwhx6x2765bg5ykspa2iryc4n-thin-provisioning-tools-1.3.0/bin/cache_check
global/cache_dump_executable = /nix/store/c2hjapacwhx6x2765bg5ykspa2iryc4n-thin-provisioning-tools-1.3.0/bin/cache_dump
global/cache_repair_executable = /nix/store/c2hjapacwhx6x2765bg5ykspa2iryc4n-thin-provisioning-tools-1.3.0/bin/cache_repair
dmeventd/executable = "/nix/store/zn40lda5d8w4gd97gk60mp94yz1p61q7-lvm2-with-dmeventd-2.03.35/bin/dmeventd"
```

I don't think I have a cache volume anywhere anymore right now, but I've been using this for thin lvs for years and it works. 

The reason why we're not just patching the lvm2 package to have these paths correctly is that it would significantly increase the closure size.
