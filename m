From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: remove unsupported versions
Date: Fri, 07 Sep 2018 14:58:12 +0000
Message-ID: <44191.rc215987899@nixpkgs.nixlore.dev>
In-Reply-To: <44191.rc215800236@nixpkgs.nixlore.dev>
References: <44191@nixpkgs.nixlore.dev> <44191.rc215800236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44191#discussion_r215987899
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6799,37 +6799,13 @@ with pkgs;
> [...]
> -    libgit2 = libgit2_0_25;
> -    openblas = openblasCompat;
> -    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
> -    llvm = llvm_38;
> -  };
> -
> -  julia_06 = callPackage ../development/compilers/julia/0.6.nix {
> +  julia = callPackage ../development/compilers/julia {

I backported this as well:

[detached HEAD 4a62ef08009] julia: readd julia_06 name, make julia an alias that selects a version, as we usually do for incompatible versions
 Author: Michael Raskin <7c6f434c@mail.ru>
 Date: Fri Sep 7 11:36:20 2018 +0300
 1 file changed, 3 insertions(+), 1 deletion(-)
