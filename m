From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Fri, 02 Feb 2018 12:44:31 +0000
Message-ID: <34457.rc165635289@nixpkgs.nixlore.dev>
In-Reply-To: <34457.rc165440377@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev> <34457.rc165440377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#discussion_r165635289
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
> @@ -0,0 +1,171 @@
> [...]
> +    unpackFile ${src}
> +    mv llvm-${version}* llvm
> +    sourceRoot=$PWD/llvm
> +    unpackFile ${compiler-rt_src}
> +    mv compiler-rt-* $sourceRoot/projects/compiler-rt
> +  '';
> +
> +  outputs = [ "out" ]

Good call.  Added.
