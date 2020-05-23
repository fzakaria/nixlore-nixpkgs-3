From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-manpages: init
Date: Sat, 23 May 2020 15:58:45 +0000
Message-ID: <82720.rc429557641@nixpkgs.nixlore.dev>
In-Reply-To: <82720.rc429529922@nixpkgs.nixlore.dev>
References: <82720@nixpkgs.nixlore.dev> <82720.rc429529922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82720#discussion_r429557641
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

OK I see. Then perhaps we can set the "default output" to be the output `man`? This way, when one installs `cmake-manpages`, they'll truly get only man pages in their environment - this is a bit more coherent with the attribute's name IMO. Perhaps by setting either `pathsToLink` under the condition of `enableManpages`?
