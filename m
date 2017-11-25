From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Sat, 25 Nov 2017 09:39:53 +0000
Message-ID: <30252.rc153042023@nixpkgs.nixlore.dev>
In-Reply-To: <30252.rc153038794@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev> <30252.rc153038794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#discussion_r153042023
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

`fwupd` increases the size of the smallContainer from 400 to 800 MiB: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.closures.smallContainer.x86_64-linux#tabs-charts
