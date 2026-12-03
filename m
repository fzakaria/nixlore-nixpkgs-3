From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.6.0
Date: Thu, 03 Dec 2026 18:26:16 +0000
Message-ID: <595036.rc4789452886@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4789452886
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203182616.1f2r5MLt6eUJm5lNCBiRq7b2kpZMJybt0QEXwGSHGHs@z>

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

it seems as if cmake is putting all the binaries alongside some bundled libraries in `$out/lib/mocktail`, but there's also `$out/bin/mocktail` with the exact same size as `$out/lib/mocktail/mocktail`

if those are duplicated, and the binary needs to be next to the vendored libraries, it's preferable to put everything into `$out/libexec` and make a symlink in `$out/bin` pointing there
