From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Tue, 27 Mar 2018 05:31:03 +0000
Message-ID: <37890.rc177311720@nixpkgs.nixlore.dev>
In-Reply-To: <37890.rc177264989@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.rc177264989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177311720
X-GitHub-Login: tobim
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

I tried $NIX_CXXSTDLIB_COMPILE at first, but that starts with the paths to libstdc++ if we don't force libcxxStdenv. In my tests libclang seems to have a few problems with libstdc++, it works flawlessly with libc++.
