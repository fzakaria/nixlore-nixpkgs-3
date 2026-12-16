From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Wed, 16 Dec 2026 20:51:29 +0000
Message-ID: <537239.rc4953051614@nixpkgs.nixlore.dev>
In-Reply-To: <537239.rc3514561150@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.rc3514561150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r4953051614
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,70 @@
> [...]
> +    enable = mkEnableOption "`jujutsu`, a powerful Git-compatible VCS";
> +
> +    settings = mkOption {
> +      type = lib.types.submodule {
> +        freeformType = format.type;
> +
> +        options = {
> +          ui.default-command = mkOption {

This is unfortunate.. I couldn't find any workaround in tree to allow this to work, so I've just dropped those options instead and made it fully freeform. Suggestions welcome if anyone knows a better way though.
