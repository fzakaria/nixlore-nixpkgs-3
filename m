From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bun: build from source
Date: Tue, 08 Dec 2026 06:19:27 +0000
Message-ID: <555390.rc4836743063@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.88bcf33c8f42@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.88bcf33c8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4836743063
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208061927.Gib_8-L6REPUpmQ4FXD2ZpBWGwVAI62aOslA5DYnrcI@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +    bootstrap
> +    bun-webkit
> +  ];
> +
> +  depsBuildBuild = lib.optionals (isLinux && isCross) [
> +    pkgsBuildBuild.stdenv.cc
> +    buildClang
> +  ];

`buildClang` should be enough, no reason to bring in GCC on top.
