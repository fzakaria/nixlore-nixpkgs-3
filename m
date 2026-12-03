From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 22:34:07 +0000
Message-ID: <595036.rc4792495492@nixpkgs.nixlore.dev>
In-Reply-To: <595036.rc4789452886@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.rc4789452886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4792495492
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203223407.JX8HOk3edvexxwArmGlUVHMpZ2B5jHJhx86XMsUmg8E@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  ];
> +
> +  # nixpkgs installs the header we need under include/libutf8proc
> +  env.NIX_CFLAGS_COMPILE = "-I${libutf8proc}/include/libutf8proc";
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"

I'm 99.9% this is a bug with upstream's CMakeLists.txt, I applied a fix anyways
