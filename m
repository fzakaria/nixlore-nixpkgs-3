From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Sun, 26 Nov 2017 00:00:12 +0000
Message-ID: <30252.rc153056765@nixpkgs.nixlore.dev>
In-Reply-To: <30252.rc153038794@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev> <30252.rc153038794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#discussion_r153056765
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -0,0 +1,90 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.fwupd;
> +  originalEtc =
> +    let
> +      isRegular = v: v == "regular";
> +      listFiles = d: builtins.attrNames (filterAttrs (const isRegular) (builtins.readDir d));

> Is there any better way to install the files to etc other than hardcoding the list of files?

I see three options:
- hardcode the list of files
- write a custom activation script
- extend the existing activation script: https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/system/etc/

I am not sure which is better: the first is fine if fwupd is the only package that needs it (you may list the files in a passthru attribute of the `fwupd` definition to keep them closer to the source), the second is hard to justify, and the third is more work and may be hard to get right, but is the right approach to support more dynamic /etc.
