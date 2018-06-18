From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: init at 1.2.3
Date: Mon, 18 Jun 2018 13:50:14 +0000
Message-ID: <42162.rc196084209@nixpkgs.nixlore.dev>
In-Reply-To: <42162.patch.f7b05cafff6e@nixpkgs.nixlore.dev>
References: <42162@nixpkgs.nixlore.dev> <42162.patch.f7b05cafff6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42162#discussion_r196084209
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchgit, vscode-utils }:
> +
> +let
> +  inherit (vscode-utils) buildVscodeMarketplaceExtension;
> +
> +  commandLineInterface = stdenv.mkDerivation {
> +    name = "wakatime";

It is mandatory that the version is included in the name.
