From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Mon, 19 Feb 2018 18:04:09 +0000
Message-ID: <35142.rc169143510@nixpkgs.nixlore.dev>
In-Reply-To: <35142.patch.2a532e2496f5@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev> <35142.patch.2a532e2496f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#discussion_r169143510
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -52,13 +53,20 @@ stdenv.mkDerivation rec {
>      # symlinks produced by build are incorrect
>      ln -sf $out/bin/{rpm,rpmquery}
>      ln -sf $out/bin/{rpm,rpmverify}
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    cd $out/bin
> +    ln -s "${nss}/lib/libnss3.dylib"

I would prefer to fix the install_name of these libraries, everything that depends on them is going to have this problem otherwise.
