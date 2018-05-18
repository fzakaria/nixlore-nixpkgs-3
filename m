From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfutils: add patch that fixes compilation under gcc8
Date: Fri, 18 May 2018 13:00:12 +0000
Message-ID: <40705.rc189260106@nixpkgs.nixlore.dev>
In-Reply-To: <40705.patch.c16d9ecb8b76@nixpkgs.nixlore.dev>
References: <40705@nixpkgs.nixlore.dev> <40705.patch.c16d9ecb8b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40705#discussion_r189260106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -10,7 +10,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0rp0r54z44is49c594qy7hr211nhb00aa5y7z74vsybbaxslg10z";
>    };
>  
> -  patches = ./debug-info-from-env.patch;
> +  patches = [
> +    ./debug-info-from-env.patch
> +    (fetchpatch {

Maybe keep the source comment, or mention that it is for GCC 8, or something
