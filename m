From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Thu, 02 Aug 2018 21:15:46 +0000
Message-ID: <43792.rc207376825@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.36ab89900b51@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.36ab89900b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207376825
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -1,65 +1,72 @@
> [...]
> -in
> -{
> +in with lib; {
>    options.services.meguca = {
>      enable = mkEnableOption "meguca";
>  
> -    baseDir = mkOption {
> +    dataDir = mkOption {

This will break configs of people using the `baseDir` option. You'd need to use `mkRenamedOptionModule` to hint at a rename.
