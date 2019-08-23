From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Fri, 23 Aug 2019 05:21:26 +0000
Message-ID: <67187.rc316977770@nixpkgs.nixlore.dev>
In-Reply-To: <67187.rc316430417@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.rc316430417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r316977770
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rm -rf external/Catch2
> +    ln -sf ${catch2.src} external/Catch2
> +  '';
> +
> +  cmakeFlags = [
> +  "-DCATCH_INCLUDE_DIR=${catch2}"
> +#  "-DTILEDB_SUPERBUILD=OFF"
> +#  "-DINCLUDE_DIR=${clang-tools}/bin"

Which ones are needed and which ones are not?
