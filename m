From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-ms-vscode-cpptools: Init at 0.12.3
Date: Thu, 31 Aug 2017 22:19:28 +0000
Message-ID: <28782.rc136462344@nixpkgs.nixlore.dev>
In-Reply-To: <28782.rc136252544@nixpkgs.nixlore.dev>
References: <28782@nixpkgs.nixlore.dev> <28782.rc136252544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28782#discussion_r136462344
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +let
> +  langComponentBinaries = stdenv.mkDerivation {
> +    name = "cpptools-language-component-binaries";
> +
> +    src = fetchurl {
> +      name = "binaries.zip";
> +      url = https://go.microsoft.com/fwlink/?linkid=854130;

I can see it resolves to <https://download.visualstudio.microsoft.com/download/pr/11151953/d3cc8b654bffb8a2f3896d101f3c3155/Bin_Linux.zip>. I assumes it would be a good idea to use this instead of the query.
