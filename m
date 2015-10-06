From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration dies on line 326
Date: Tue, 06 Oct 2015 18:18:03 +0000
Message-ID: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing `nixos-rebuild switch` a few times I got the following error message:

Died at /nix/var/nix/profiles/system/bin/switch-to-configuration line 326

Which contains:

```
my $prevSystemd = abs_path("/proc/1/exe") or die;
```

After completely removing and reinstalling everything the error was gone. Unfortunately after a few interations of reconfigurations the error resurfaced. Using `nixos-install` to rebuild my NixOS installation does work without any problems.

The [issue 611](https://github.com/NixOS/nix/issues/611) states the same error, and I do have chroot enabled, but it did work fine with chroot enabled for some time, so I doubt that chroot is the cause.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10261
