From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix icc profile validation
Date: Fri, 05 Oct 2018 06:44:46 +0000
Message-ID: <47903.rc222905889@nixpkgs.nixlore.dev>
In-Reply-To: <47903.patch.df4456a4779c@nixpkgs.nixlore.dev>
References: <47903@nixpkgs.nixlore.dev> <47903.patch.df4456a4779c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47903#discussion_r222905889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./urw-font-files.patch
>      ./doc-no-ref.diff
> +    ./0001-For-ICC-profile-validation-have-cups-id-iteself-as-D.patch

I didn't use `fetchpatch`, as the source url `http://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=bc3df0773fcc` caused problems.
