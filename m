From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: patch upstream issue #18
Date: Mon, 24 Feb 2020 08:38:07 +0000
Message-ID: <80014.rc383132259@nixpkgs.nixlore.dev>
In-Reply-To: <80014.patch.eea7fd996a52@nixpkgs.nixlore.dev>
References: <80014@nixpkgs.nixlore.dev> <80014.patch.eea7fd996a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80014#discussion_r383132259
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -10,6 +15,17 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>      sha256 = "0cghk1a0ki1063ci63imakmggwzkky1hx6lhrvc0wjfv754wsklb";
>    };
> +  # See https://github.com/Martchus/cpp-utilities/issues/18
> +  patches = [
> +    (fetchurl {

Please use `fetchpatch`!
