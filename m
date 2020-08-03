From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Mon, 03 Aug 2020 17:50:12 +0000
Message-ID: <75800.rc464569764@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463915426@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463915426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r464569764
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,142 @@ with lib;
> [...]
> +  options.networking.wireless.iwd = {
> +    enable = mkEnableOption "iwd";
> +
> +    interfaces = mkOption {
> +      type = types.nullOr (types.listOf types.str);
> +      example = [ "wlp2s0" ];
> +      apply = x: if x == null then x else concatStringsSep " " x;
> +      default = null;

Usually the order doesn't matter yeah. But it still messes with determinism a bit, since flipping imports can lead to different final system derivations.

Anyways, I have a plan for fixing these problems, let's leave this at `listOf str` for now then :)
