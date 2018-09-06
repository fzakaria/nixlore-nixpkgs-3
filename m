From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: remove unsupported versions
Date: Thu, 06 Sep 2018 22:56:27 +0000
Message-ID: <44191.rc215802530@nixpkgs.nixlore.dev>
In-Reply-To: <44191.rc215800236@nixpkgs.nixlore.dev>
References: <44191@nixpkgs.nixlore.dev> <44191.rc215800236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44191#discussion_r215802530
X-GitHub-Login: garrison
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

As an aside, I am a pretty serious user (and also a developer of) julia, but only a casual user/developer of nixpkgs.  If having my perspective on julia-related pull requests here in the future would be helpful, feel free to add me to the maintainers list.  (I'm guessing this is the most reliable way to be CCed on any related changes, which would allow me to make comments before things are merged.)
