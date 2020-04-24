From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Fri, 24 Apr 2020 18:01:38 +0000
Message-ID: <83904.rc414762859@nixpkgs.nixlore.dev>
In-Reply-To: <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r414762859
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -176,9 +157,13 @@ in {
> [...]
> -      services.sanoid.settings = mkMerge [
> -        (mapAttrs' (d: v: nameValuePair ("template_" + d) v.settings) cfg.templates)
> -        (mapAttrs (d: v: v.settings) cfg.datasets)
> +      services.sanoid.settings =
> +        let mergeSettings = v: mkMerge [
> +          (lib.mapAttrs (n: lib.mkDefault) (lib.filterAttrs (n: v: n!="settings") v))
> +          v.settings
> +        ]; in mkMerge [

Sorry for neglecting this PR, but I think this should be done through the dataset/template specific settings option.
