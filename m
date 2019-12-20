From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #75946 from davidtwco/computecpp-init
Date: Fri, 20 Dec 2019 11:15:56 +0000
Message-ID: <75946.rc360330714@nixpkgs.nixlore.dev>
In-Reply-To: <75946.rc359897688@nixpkgs.nixlore.dev>
References: <75946@nixpkgs.nixlore.dev> <75946.rc359897688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75946#discussion_r360330714
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/computecpp/default.nix b/pkgs/development/compilers/computecpp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "ldd-link"
> +      "llvm-spirv"
> +      "module-pack-wrapper"
> +      "sycl-bundler"
> +    ];
> +    libaries = stdenv.lib.makeLibraryPath [
> +      stdenv.cc.cc.lib
> +      ncurses5

My guess is that `libtinfo.so` has been stripped of debug symbols. Does this prevent the program from starting?
