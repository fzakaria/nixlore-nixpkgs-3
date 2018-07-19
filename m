From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Thu, 19 Jul 2018 00:06:15 +0000
Message-ID: <43531.c406111713@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406111713
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. I wrote a test:
````
with import ./. {};

# This tests that libraries listed in LD_LIBRARY_PATH take precedence over those listed in RPATH.
let
  libhello = stdenv.mkDerivation {
    name = "libhello";

    code = ''
      const char* getGreeting() { return "Hello, world!"; }
    '';

    unpackPhase = ''
      echo "$code" > libhello.c
    '';

    installPhase = ''
      mkdir -p $out/lib
      $CC -c -fpic libhello.c
      $CC -shared libhello.o -o $out/lib/libhello.so
    '';
  };

  libgoodbye = libhello.overrideAttrs (_: {
    name = "libgoodbye";
    code = ''
      const char* getGreeting() { return "Goodbye, world!"; }
    '';
  });

  testProgram = stdenv.mkDerivation {
    name = "hello-test";

    buildInputs = [ libhello ];

    code = ''
      #include <stdio.h>

      extern const char* getGreeting(void);

      int main() {
        puts(getGreeting());
      }
    '';

    unpackPhase = ''
      echo "$code" > hello-test.c
    '';

    installPhase = ''
      mkdir -p $out/bin
      $CC -c hello-test.c
      $CC hello-test.o -lhello -o $out/bin/hello-test
    '';
  };

in runCommand "test-LD_LIBRARY_PATH" { nativeBuildInputs = [ testProgram ]; } ''
  [ "$(hello-test | tee /dev/stderr)" = "Hello, world!" ]
  [ "$(LD_LIBRARY_PATH=${libgoodbye}/lib hello-test | tee /dev/stderr)" = "Goodbye, world!" ]
  touch $out
''
````
and it seems to work as expected even without this patch.
