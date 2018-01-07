From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Sun, 07 Jan 2018 15:28:40 +0000
Message-ID: <33478.rc160052441@nixpkgs.nixlore.dev>
In-Reply-To: <33478.patch.8b21391127ca@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev> <33478.patch.8b21391127ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#discussion_r160052441
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bc/default.nix b/pkgs/tools/misc/bc/default.nix
> @@ -7,11 +7,22 @@ stdenv.mkDerivation rec {
>      sha256 = "62adfca89b0a1c0164c2cdca59ca210c1d44c3ffc46daf9931cf4942664cb02a";
>    };
>  
> -  configureFlags = [ "--with-readline" ];
> +  configureFlags = [
> +    "--with-readline"
> +    "CC_FOR_BUILD=${buildPackages.stdenv.cc.targetPrefix}gcc"

Should be done by stdenv and by default.
