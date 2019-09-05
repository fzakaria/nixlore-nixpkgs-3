From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Thu, 05 Sep 2019 12:38:58 +0000
Message-ID: <67187.c528343869@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-528343869
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, just to note, the following patch allows the package build to complete successfully for me:
> 
> ```
> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> index 3c0a4d02c9e..0cb4108486e 100644
> --- a/pkgs/development/libraries/tiledb/default.nix
> +++ b/pkgs/development/libraries/tiledb/default.nix
> @@ -36,6 +36,8 @@ stdenv.mkDerivation {
>  
>    makeTarget = "tiledb";
>  
> +  installTargets = "install-tiledb";
> +
>    nativeBuildInputs = [clang-tools cmake doxygen  gtest];
>  
>    buildInputs = [ catch2 zlib lz4 bzip2 zstd spdlog_0 tbb openssl boost libpqxx python ];
> ```

Thanks @ihnorton . I will update this change.
