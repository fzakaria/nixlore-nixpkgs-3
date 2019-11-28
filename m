From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Thu, 28 Nov 2019 04:17:25 +0000
Message-ID: <74330.rc351586899@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r351586899
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -1,19 +1,18 @@
> [...]
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libX11, libXtst, qt5 }:
> +
>  stdenv.mkDerivation rec {
> -  name = "qjoypad-4.1.0";
> -  src = fetchurl {
> -    url = "mirror://sourceforge/qjoypad/${name}.tar.gz";
> -    sha256 = "1jlm7i26nfp185xrl41kz5z6fgvyj51bjpz48cg27xx64y40iamm";
> +  name = "qjoypad-${version}";

```suggestion
  pname = "qjoypad";
```
