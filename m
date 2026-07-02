From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 02 Jul 2026 16:17:00 +0000
Message-ID: <537239.rc3514561150@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3514561150
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702161700.et7H_5jCj3tHldb-_tpF-o2LcbX2KfSG9Dp4JsNp1jM@z>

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

Are you planning on writing all available options here, or are these 2 special enough to justify an explicit option?
