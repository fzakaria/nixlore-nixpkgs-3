From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvisvgm upstream version
Date: Thu, 05 Dec 2019 22:44:19 +0000
Message-ID: <75070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75070
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting errors with the version of dvisvgm bundled with texlive 2019 so I created a separate, texlive-independent version which works well. (If you're curious about the issue I was seeing it was related to compatibility between ghostscript and dvisvgm. I can be more specific if anyone wants, but reporting that issue is not the main purpose of this).

Here's the build expression I'm using (`texlive-bin` is `pkgs.texlive.bin.core`):
```nix
{ stdenv, fetchFromGitHub, pkgconfig
, autoreconfHook
, texlive-bin
, ghostscript
, brotli
, woff2
, zlib
, freetype
, potrace
, xxHash
}:

stdenv.mkDerivation rec {
  version = "2.8.1";
  pname = "dvisvgm";
  tlType = "bin";

  src = fetchFromGitHub {
    owner = "mgieseki";
    repo = "dvisvgm";
    rev = version;
    sha256 = "0bnqqca15zdvz2rrjnkmnwgrr0d6hxs736ibw26588bpz54mag5i";
  };

  nativeBuildInputs = [ autoreconfHook pkgconfig ];
  propagatedBuildInputs = [
    texlive-bin
    ghostscript
    brotli
    woff2
    zlib
    freetype
    potrace
    xxHash
  ];

  configureFlags = [
    "--with-kpathsea=${texlive-bin}"
  ];

  enableParallelBuilding = true;

  meta = {
    platforms = stdenv.lib.platforms.linux;
  };
}
```

How would people feel about a PR with a dvisvgm package uncoupled from the texlive version in addition to the one currently there? I could name it `dvisvgm-upstream` or `dvisvgm-dev` or something like that. Note that I'm currently using this as a separate build expression but for a PR I'd put it in the texlive bin nix file. Note also that this package can be used identically to any other texlive package. The only difference to the end user is to get an option of a newer version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75070
