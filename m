From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 instance bricked after nixos-rebuild switch --upgrade (unstable channel)
Date: Fri, 11 Mar 2016 18:10:30 +0000
Message-ID: <13839.c195482205@nixpkgs.nixlore.dev>
In-Reply-To: <13839@nixpkgs.nixlore.dev>
References: <13839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13839#issuecomment-195482205
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes https://github.com/NixOS/nixpkgs/commit/ed5920ec6552be6a1e03b15a21db9f3c792898eb seems to be the solution.

It's best not to run `nix-collect-garbage -d` until you are 100% that everything works. If you still have an old generation of your system lying around you can simple choose it in your boot loader.

You can patch your initrd by editing the init file. Afterwards repack it with:

```
cd ${initrdRoot}
ls # should show: dev  etc  init  nix  proc  sys
find * -print0 | cpio -o -H newc -R 0:0 --null | gzip > new-initrd
```

Backup your old initrd and replace it with your new one.

As an alternative you can boot into a live system mount your filesystems and rerun `nixos-install` or rebuild nixos after chrooting into your old system.
