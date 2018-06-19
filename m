From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: init at 1.2.3
Date: Tue, 19 Jun 2018 06:56:43 +0000
Message-ID: <42162.rc196312059@nixpkgs.nixlore.dev>
In-Reply-To: <42162.patch.f7b05cafff6e@nixpkgs.nixlore.dev>
References: <42162@nixpkgs.nixlore.dev> <42162.patch.f7b05cafff6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42162#discussion_r196312059
X-GitHub-Login: Mic92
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

We have already a wakatime package, can you reuse it here?
