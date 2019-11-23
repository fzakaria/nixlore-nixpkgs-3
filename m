From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 19:22:32 +0000
Message-ID: <67284.rc349885989@nixpkgs.nixlore.dev>
In-Reply-To: <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349885989
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -121,6 +121,7 @@ stdenv.mkDerivation ({
>               grep -q _DYNAMIC_LINKER "$header" || continue
>               echo "  fixing \`$header'..."
>               sed -i "$header" \
> +  inherit version;

It seems like there are bunch of problems in this commit now...
