From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Mon, 26 Mar 2018 23:24:46 +0000
Message-ID: <37890.rc177264989@nixpkgs.nixlore.dev>
In-Reply-To: <37890.patch.04f3b76dcec2@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.patch.04f3b76dcec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177264989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cquery/default.nix b/pkgs/development/tools/misc/cquery/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "-DCLANG_CXX=ON"
> +  ];
> +
> +  postFixup = ''
> +    # We need to tell cquery where to find the standard library headers.
> +
> +    args="\"-isystem\", \"${if (stdenv.hostPlatform.libc == "glibc") then stdenv.cc.libc.dev else stdenv.cc.libc}/include\""
> +    args+=", \"-isystem\", \"${llvmPackages.libcxx}/include/c++/v1\""

if `llvmPackages.libcxx` is in `buildInputs, `$NIX_CXXSTDLIB_COMPILE` should be used instead.
