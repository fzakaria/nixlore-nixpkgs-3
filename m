From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should make-wrapper.sh reset the extraFlagsArray?
Date: Mon, 21 Mar 2016 15:25:08 +0000
Message-ID: <2537.c199337965@nixpkgs.nixlore.dev>
In-Reply-To: <2537@nixpkgs.nixlore.dev>
References: <2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2537#issuecomment-199337965
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasoning behind it is that you can programmatically change argument flags by invoking other programs in the wrapper (which is quite sensible):
``` nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "test";
  src = ./.;

  buildInputs = [ makeWrapper ];

  installPhase = ''
    mkdir -p $out/bin
    echo -e '#!/bin/sh \necho "hello world, it’s a me, $@"' > $out/bin/hello
    chmod +x $out/bin/hello
    wrapProgram $out/bin/hello --run 'echo "WRAPPED!"' \
                               --run 'extraFlagsArray+="Mario!"'
  '';
}
```
I tested it, making it local seems to work well and should decrease the likelyhood of an accidental bug:
``` patch
@@ -2,7 +2,7 @@ makeWrapper() {
     local original=$1
     local wrapper=$2
     local params varName value command separator n fileNames
-    local argv0 flagsBefore flags
+    local argv0 flagsBefore flags extraFlagsArray

     mkdir -p "$(dirname $wrapper)"
```
A bit of documentation would be nice, though, _cf._ https://github.com/NixOS/nixpkgs/issues/12693
