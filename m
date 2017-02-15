From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mask `hostname`, `whoami` and `date` in builds
Date: Wed, 15 Feb 2017 22:48:11 +0000
Message-ID: <22849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22849
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've tried to package a `tcptrace` tool. It was very easy, but during building it injects current hostname, build user and current datetime into executable, thus rendering it non-deterministic.

What is the correct way to handle this? Should I patch inplace or `hostname`, `whoami` and `date` should be replaced with smth immutable in default `stdenv`?

### Steps to reproduce

```
{ stdenv, fetchurl, libpcap }:

stdenv.mkDerivation rec {
  name = "tcptrace-${version}";
  version = "6.6.7";
  src = fetchurl {
    url = "http://www.tcptrace.org/download/${name}.tar.gz";
    sha256 = null; #nevermind :)
  };
  buildInputs = [ libpcap ];
  patchPhase = ''
    sed -i \
      -e 's/BUILT_USER/"nix"/' \
      -e 's/BUILT_DATE/"start of time"/' \
      -e 's/BUILT_HOST/"everywhere"/' \
     version.c
  '';
  installPhase = ''
    mkdir -p $out/bin $out/man/man1
    install tcptrace $out/bin/tcptrace
    install tcptrace.man $out/man/man1/tcptrace.1
  '';
}
```

Relevant part of makefile:
```
    192 # special rule for version.c
    193 # needs to be recompiled EVERY time
    194 #
    195 # If you have problems getting "whoami", "hostname", or "date" to run on
    196 # your machine, just hack in a quick string below in place of the command.
    197 version.o: ${CFILES} Makefile
    198         ${CC} ${CFLAGS} -o version.o -c $(srcdir)/version.c \
    199         -DBUILT_USER="\"`whoami`\"" -DBUILT_HOST="\"`hostname`\"" -DBUILT_DATE="\"`date`\""
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22849
