From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Wed, 13 Mar 2019 15:47:37 +0000
Message-ID: <56540.rc265197071@nixpkgs.nixlore.dev>
In-Reply-To: <56540.rc264856329@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.rc264856329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r265197071
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -36,21 +41,44 @@ let
> [...]
> +  in runCommand "rustc-cross-${stdenv.hostPlatform.config}" {} ''
> +    mkdir -p $out
> +    cp -a ${buildPackages.rustc}/. $out/
> +    chmod u+w -R $out
> +
> +    rm -rf $out/lib/rustlib/${stdenv.hostPlatform.config}
> +    cp -a \
> +      ${pkgsCross."${host}".rustc}/lib/rustlib/${stdenv.hostPlatform.config}/. \

I think `pkgs.rustc` is where just the target is aarch64 and build & host are x86
