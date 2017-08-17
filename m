From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Thu, 17 Aug 2017 16:32:16 +0000
Message-ID: <27743.rc133764318@nixpkgs.nixlore.dev>
In-Reply-To: <27743.rc133746436@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev> <27743.rc133746436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#discussion_r133764318
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -47,9 +126,11 @@ stdenv.mkDerivation rec {
> [...]
>        cd ../phobos
>        mkdir $out/lib
> -      ${let bits = if stdenv.is64bit then "64" else "32";
> -            osname = if stdenv.isDarwin then "osx" else "linux"; in
> -      "cp generated/${osname}/release/${bits}/libphobos2.a $out/lib"
> +      ${
> +          let bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;
> +          osname = if stdenv.isDarwin then "osx" else "linux";

Now also fixed, thanks again.

One question. While working on those two derivations I sometimes made changes to them but `nix-build -K -A dmd` did not trigger a rebuild.
I was under the impression that changing the derivation file in any way should always lead to a new hash and therefore need to trigger a rebuild.
I then thought that maybe nix is expanding the script in any form and can therefore cancel out some changes without a rebuild.
Any way, this happend again with this last commit and I simply added two empty new lines somewhere to trigger a rebuild.
