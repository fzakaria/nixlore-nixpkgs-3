From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 10:28:15 +0000
Message-ID: <44621.rc209215862@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208992378@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208992378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209215862
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -97,7 +96,7 @@ in
>      system.build.sdImage = pkgs.stdenv.mkDerivation {
>        name = config.sdImage.imageName;
>  
> -      buildInputs = with pkgs; [ dosfstools e2fsprogs mtools libfaketime utillinux ];
> +      nativeBuildInputs = with pkgs.buildPackages; [ dosfstools e2fsprogs mtools libfaketime utillinux ];

> To me it seems like the preference, if we'd started with cross compilation in mind, would have been to somehow be more explicit, not use this insane splicing that's hard to reason about.

Yes, if someone had >10 years ago from the start decided that cross-compilation would be a thing to support and take it into the account in the design, things would have certainly been designed differently, no question about that. But hindsight is 20/20, and what we have now is what he have, and almost certainly is too late to change. Rewriting/redesigning interfaces for essentially a minority use case (and I really don't see the situation changing with the x86 monopoly for desktops and servers still being strong as ever) and breaking the existing code of the 90% of the userbase who have no need for cross compilation is not the correct tradeoff. (This is a personal opinion, but I don't think I'm the only one).

In other words, of the following choices:

a. Not supporting cross-compilation in Nixpkgs at all,
b. Supporting cross-compilation but with minimal possible changes to existing packages with compat tricks like splicing and separate `buildInputs`, `PATH` etc. logic in stdenv between native and cross cases,
c. Redesigning the entirety of nixpkgs around cross-compilation and changing each and single package,

I would pick b. any day, by a long shot (followed by a. then c.).

> I don't think we're solving any problem by requiring the use of callPackage, we're just obscuring the code.

Actually, regardless of cross-compilation, using `callPackage` here would be an improvement because then you could use `.override` to change say, the version of `e2fsprogs` used here. Currently when I try it I just get something like `error: attribute 'override' in selection path 'config.system.build.sdImage.override' not found` which is inconsistent with all the rest of the 99% of the derivations in Nixpkgs.
