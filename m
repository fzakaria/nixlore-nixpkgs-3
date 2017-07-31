From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Mon, 31 Jul 2017 19:36:48 +0000
Message-ID: <27796.rc130440890@nixpkgs.nixlore.dev>
In-Reply-To: <27796.rc130431041@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev> <27796.rc130431041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#discussion_r130440890
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postage.nix b/nixos/modules/services/databases/postage.nix
> @@ -0,0 +1,180 @@
> [...]
> +in {
> +
> +  options.services.postage = {
> +    enable = mkEnableOption "PostgreSQL Administration for the web";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.postage;

I added the `defaultText` but somehow GitHub is not outdating your comment.
