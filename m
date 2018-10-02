From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Tue, 02 Oct 2018 11:05:33 +0000
Message-ID: <47542.rc221908123@nixpkgs.nixlore.dev>
In-Reply-To: <47542.patch.b3531b9719f3@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev> <47542.patch.b3531b9719f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#discussion_r221908123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/7/default.nix b/pkgs/development/compilers/gcc-arm-embedded/7/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "gcc-arm-embedded-${version}";
> +  version = "7-2018-q2-update";
> +  subdir = "7-2018q2";
> +
> +  urlString = "https://developer.arm.com/-/media/Files/downloads/gnu-rm/${subdir}/gcc-arm-none-eabi-${version}-linux.tar.bz2";
> +
> +  src = fetchurl { url=urlString; sha256="0sgysp3hfpgrkcbfiwkp0a7ymqs02khfbrjabm52b5z61sgi05xv"; }

trailing `;` is missing.

```
src = fetchurl { 
  url = "https://developer.arm.com/-/media/Files/downloads/gnu-rm/${subdir}/gcc-arm-none-eabi-${version}-linux.tar.bz2";
  sha256="0sgysp3hfpgrkcbfiwkp0a7ymqs02khfbrjabm52b5z61sgi05xv"; 
}; 
```
