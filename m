From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: support darwin
Date: Tue, 05 Jun 2018 22:02:46 +0000
Message-ID: <41503.rc193236824@nixpkgs.nixlore.dev>
In-Reply-To: <41503.patch.9aba987f37dd@nixpkgs.nixlore.dev>
References: <41503@nixpkgs.nixlore.dev> <41503.patch.9aba987f37dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41503#discussion_r193236824
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -15,11 +15,15 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkgconfig zlib ];
>  
> +  buildInputs = [] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    libiconv darwin.apple_sdk.frameworks.Security

Can you put libiconv in buildInputs? The conditional should not be necessary.
