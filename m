From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: init at 1.2.3
Date: Tue, 19 Jun 2018 13:32:56 +0000
Message-ID: <42162.rc196425098@nixpkgs.nixlore.dev>
In-Reply-To: <42162.rc196312059@nixpkgs.nixlore.dev>
References: <42162@nixpkgs.nixlore.dev> <42162.rc196312059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42162#discussion_r196425098
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchgit, vscode-utils }:
> +
> +let
> +  inherit (vscode-utils) buildVscodeMarketplaceExtension;
> +
> +  cliVer = "10.2.1";
> +  commandLineInterface = stdenv.mkDerivation {

Works with current wakatime version though it still attempts to update. Should be fixed with #42238.
