From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Mon, 27 Jul 2015 21:17:55 +0000
Message-ID: <9003.c125345751@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125345751
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now it works... :flushed: 

I've already tested `hardware.opengl.driSupport32Bit` but the problem was that I had to reboot my machine to take effect (e.g. no `nixos-rebuild test`)

Deleting these two files fixed my "real" issue:

```
rm ./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6.0.18 ./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6
```

EDIT: Seems like I need to delete more files. Currently testing.
