From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-manpages: init
Date: Sat, 23 May 2020 16:00:46 +0000
Message-ID: <82720.rc429557799@nixpkgs.nixlore.dev>
In-Reply-To: <82720.rc429529922@nixpkgs.nixlore.dev>
References: <82720@nixpkgs.nixlore.dev> <82720.rc429529922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82720#discussion_r429557799
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9971,6 +9971,9 @@ in
>    cmake_2_8 = callPackage ../development/tools/build-managers/cmake/2.8.nix { };
>  
>    cmake = libsForQt5.callPackage ../development/tools/build-managers/cmake { };
> +  cmake-manpages = cmake.override {
> +    enableManpages = true; inherit (python3Packages) sphinx;

Also, it'd be nice if this:

> Enabling this by default will introduce a whole bunch of python dependencies into the darwin stdenv, we had a similar problem with llvm/clang.

([Comment by @lnl7](https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-342398586)) was explained in a comment somewhere.
