From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Mon, 04 Nov 2019 14:36:42 +0000
Message-ID: <72747.r311109970@nixpkgs.nixlore.dev>
In-Reply-To: <72747@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#pullrequestreview-311109970
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding this tool, I might need it in a near future.

From the build log, it seems you are missing `json_c` and `ncurses` dependencies.
It can also be built with default GCC 8+ with some flags. Looking around, Debian does that and also has a [small patch for better reproducibility](https://salsa.debian.org/debian/nfstrace/blob/debian/0.4.3.1-3/debian/patches/reproducible_build.patch) of the build (don't leak CMake version and build date).

I played with it locally and ended up with:

```nix
{ cmake, fetchFromGitHub, fetchpatch, json_c, libpcap, ncurses, stdenv }:

stdenv.mkDerivation rec {
  pname = "nfstrace";
  version = "0.4.3.2";

  src = fetchFromGitHub {
    owner = "epam";
    repo = "nfstrace";
    rev = "${version}";
    sha256 = "1djsyn7i3xp969rnmsdaf5vwjiik9wylxxrc5nm7by00i76c1vsg";
  };

  patches = [
    (fetchpatch {
      url = "https://salsa.debian.org/debian/nfstrace/raw/debian/0.4.3.1-3/debian/patches/reproducible_build.patch";
      sha256 = "0fd96r8xi142kjwibqkd46s6jwsg5kfc5v28bqsj9rdlc2aqmay5";
    })
  ];

  buildInputs = [ json_c libpcap ncurses ];
  nativeBuildInputs = [ cmake ];

  # To build with GCC 8+ it needs:
  CXXFLAGS = [ "-Wno-class-memaccess" "-Wno-ignored-qualifiers" ];
  # CMake can't find json_c without:
  NIX_CFLAGS_COMPILE="-I${json_c.dev}/include/json-c";

  doCheck = false; # requires network access

  meta = with stdenv.lib; {
    homepage = "http://epam.github.io/nfstrace/";
    description = "NFS and CIFS tracing/monitoring/capturing/analyzing tool";
    license = licenses.gpl2;
    platforms = platforms.all;
  };
}
```
Feel free to reuse that.

(I tested running the test suite but it requires network access so it won't be possible in nix build sandbox)
