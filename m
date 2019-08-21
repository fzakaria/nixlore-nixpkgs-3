From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 21 Aug 2019 22:33:58 +0000
Message-ID: <67187.rc316430417@nixpkgs.nixlore.dev>
In-Reply-To: <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r316430417
X-GitHub-Login: jonringer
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

let nix take care of setting those things like include, library, and other common dirs.
