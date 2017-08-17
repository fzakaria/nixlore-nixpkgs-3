From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Thu, 17 Aug 2017 15:26:13 +0000
Message-ID: <27743.rc133746436@nixpkgs.nixlore.dev>
In-Reply-To: <27743.patch.0842a451ef6d@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev> <27743.patch.0842a451ef6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#discussion_r133746436
X-GitHub-Login: Ericson2314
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

Thanks for making the other two fixes! Last thing would be using `hostPlatform` and not assuming Linux:
```nix
let
  bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;
  osname = if stdenv.hostPlatform.isDarwin then "osx" else stdenv.hostPlatform.parsed.kernel.name;
  extension = if stdenv.hostPlatform.isDarwin then "a" else "{a,so}";
in ...
```
