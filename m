From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: fix compilation with libgif 5.2
Date: Wed, 20 Nov 2019 01:07:27 +0000
Message-ID: <73040.rc348247895@nixpkgs.nixlore.dev>
In-Reply-To: <73040.rc348217065@nixpkgs.nixlore.dev>
References: <73040@nixpkgs.nixlore.dev> <73040.rc348217065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73040#discussion_r348247895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gnash/default.nix b/pkgs/misc/gnash/default.nix
> @@ -93,6 +93,13 @@ stdenv.mkDerivation {
>      ++ optionals enablePlugins   [ xulrunner npapi_sdk ]
>      ++ optionals enableGTK       [ gtk2 gnome2.gtkglext gnome2.GConf ];
>  
> +  patches = [
> +    (fetchpatch { # fix compilation due to bad detection of libgif version: https://savannah.gnu.org/patch/index.php?9873
> +      url = "https://savannah.gnu.org/patch/download.php?file_id=47859";

Redirects do not affect hash mismatches (unless they change to point to a different file). The only thing that matters for fixed output derivations is the final content. Here, the output after passing the patch through `filterdiff`, so the hash will not match the one of unprocessed patch as described above.
