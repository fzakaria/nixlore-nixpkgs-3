From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: apply patch for CVE-2018-19876
Date: Sat, 16 Feb 2019 23:15:22 +0000
Message-ID: <55894.rc257481226@nixpkgs.nixlore.dev>
In-Reply-To: <55894.patch.7c28cb299d78@nixpkgs.nixlore.dev>
References: <55894@nixpkgs.nixlore.dev> <55894.patch.7c28cb299d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55894#discussion_r257481226
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -20,6 +20,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "0c930mk5xr2bshbdljv005j3j8zr47gqmkry3q6qgvqky6rjjysy";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Maybe add a comment with the reported issue or pr?
