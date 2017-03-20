From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coursier: init at 1.0.0-M15
Date: Mon, 20 Mar 2017 16:17:57 +0000
Message-ID: <24108.c287811975@nixpkgs.nixlore.dev>
In-Reply-To: <24108@nixpkgs.nixlore.dev>
References: <24108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24108#issuecomment-287811975
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT**: Scratch that, I forgot since I'm not in `nix-shell` it still has my system PATH set.

@NeQuissimus So I added the changes suggested above, ran `nix-build -A coursier -K` and it seems to work. I tested this by creating a `in/foo.md` with a tut shed in it and running the following command (taken from [here](https://github.com/tpolecat/tut#quick-start-standalone)):

```
$ ./result/bin/coursier launch -r "https://dl.bintray.com/tpolecat/maven/" org.tpolecat:tut-core_2.11:0.4.8 -- in out '.*\.md$' -classpath $(./result/bin/coursier fetch -p com.chuusai:shapeless_2.11:2.3.1)
```

and I do see it saying "compiling: in/foo.md" (and if I purposefully make the code in the file tut indeed does fail)

Then out of curiosity I decided to see what happens if I removed `makeWrapper` and the `jre`:

```diff
diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
index 7a2b3e8e1d..17cd828a64 100644
--- a/pkgs/development/tools/coursier/default.nix
+++ b/pkgs/development/tools/coursier/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, jre }:
+{ stdenv, fetchurl }:

 stdenv.mkDerivation rec {
   name    = "coursier-${version}";
@@ -9,15 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "610c5fc08d0137c5270cefd14623120ab10cd81b9f48e43093893ac8d00484c9";
   };

-  nativeBuildInputs = [ makeWrapper ];
-
   phases = "installPhase";

   installPhase = ''
     mkdir -p $out/bin
     cp ${src} $out/bin/coursier
     chmod +x $out/bin/coursier
-    wrapProgram $out/bin/coursier --prefix PATH ":" ${jre}/bin ;
   '';

   meta = with stdenv.lib; {
```

I confirmed `./result/bin` now only contains `coursier` instead of both the wrapper and unwrapper version. Yet when I run the same command above it continues to work.. does this mean `tut` doesn't need the JRE? And if not, then where is it coming from? I downloaded the `coursier` script and looked inside and the first thing it does is call `exec java`..
