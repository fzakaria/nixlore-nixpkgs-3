From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release-combined: adds aarch64-linux as supported
Date: Thu, 20 Dec 2018 15:37:03 +0000
Message-ID: <52534.rc243315848@nixpkgs.nixlore.dev>
In-Reply-To: <52534.rc243311780@nixpkgs.nixlore.dev>
References: <52534@nixpkgs.nixlore.dev> <52534.rc243311780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534#discussion_r243315848
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -63,24 +65,24 @@ in rec {
> [...]
> +        (except ["aarch64-linux"] nixos.tests.installer.swraid)
> +        (except ["aarch64-linux"] nixos.tests.installer.btrfsSimple)
> +        (except ["aarch64-linux"] nixos.tests.installer.btrfsSubvols)
> +        (except ["aarch64-linux"] nixos.tests.installer.btrfsSubvolDefault)
> +        (except ["aarch64-linux"] nixos.tests.boot.biosCdrom)
> +        #(except ["aarch64-linux"] nixos.tests.boot.biosUsb) # disabled due to issue #15690
> +        (except ["aarch64-linux"] nixos.tests.boot.uefiCdrom)
> +        (except ["aarch64-linux"] nixos.tests.boot.uefiUsb)

This is done so to fast-track this PR, while keeping the channel advancing, while working on making them work.

Right now the issue is that the trace stops at the `map` function, and I need to dig to see what's the issue. (Except for bios* tests which obviously won't work.) Here's using `all nixos.tests.boot.uefiUsb`.

```
~/tmp/nixpkgs/nixpkgs $ time nix-instantiate nixos/release-combined.nix --show-trace
warning: dumping very large path (> 256 MiB); this may run out of memory
error: while evaluating 'hydraJob' at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/customisation.nix:157:14, called from /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release-combined.nix:41:12:
while evaluating the attribute 'drvPath' at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/customisation.nix:174:13:
while evaluating the attribute 'drvPath' at /Users/samuel/tmp/nixpkgs/nixpkgs/lib/customisation.nix:141:13:
while evaluating the attribute 'constituents' of the derivation 'nixos-19.03pre56789.gfedcba' at /Users/samuel/tmp/nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating anonymous function at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release-combined.nix:50:35, called from undefined position:
attribute 'aarch64-linux' missing, at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/release-combined.nix:50:43
Command exited with non-zero status 1
```

I think (hope) that all of the installer and boot tests that could work on aarch64 are currently failing on a common issue. They all fail with what looks like the same error "attribute 'aarch64-linux' missing", which could realistically be from a common cause.
