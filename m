From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apt: 1.4.6 -> 1.8.4
Date: Sat, 19 Oct 2019 22:02:57 +0000
Message-ID: <69571.rc336755440@nixpkgs.nixlore.dev>
In-Reply-To: <69571.patch.2c7ff92362a4@nixpkgs.nixlore.dev>
References: <69571@nixpkgs.nixlore.dev> <69571.patch.2c7ff92362a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69571#discussion_r336755440
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apt/default.nix b/pkgs/tools/package-management/apt/default.nix
> @@ -16,17 +17,17 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig cmake ninja ];
>  
>    buildInputs = [
> -    cmake perlPackages.perl curl gtest lzma bzip2 lz4 db dpkg libxslt.bin
> +    perlPackages.perl curl gtest gnutls lzma bzip2 lz4 zstd libseccomp udev db dpkg libxslt.bin

 `gtest` + `libxslt` are only needed at build time and should be in `nativeBuildInputs`
