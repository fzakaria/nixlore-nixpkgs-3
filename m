From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.3.2 -> 3.7.5
Date: Sat, 31 Aug 2019 12:12:42 +0000
Message-ID: <67807.rc319722076@nixpkgs.nixlore.dev>
In-Reply-To: <67807.rc319709886@nixpkgs.nixlore.dev>
References: <67807@nixpkgs.nixlore.dev> <67807.rc319709886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67807#discussion_r319722076
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/roxterm/default.nix b/pkgs/applications/misc/roxterm/default.nix
> @@ -1,54 +1,38 @@
> [...]
> -let version = "3.3.2";
> -in stdenv.mkDerivation rec {
> -  name = "roxterm-${version}";
> +stdenv.mkDerivation rec {
> +  pname = "roxterm";
> +  version = "3.7.5";
>  
>    src = fetchurl {

Why is this?  Why is it better to use `fetchFromGitHub` when pulling down an archive from GitHub than `fetchurl`?
