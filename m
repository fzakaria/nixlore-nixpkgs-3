From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Tue, 11 Sep 2018 11:46:32 +0000
Message-ID: <46514.c420245087@nixpkgs.nixlore.dev>
In-Reply-To: <46514@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#issuecomment-420245087
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I can add myself as a maintainer - I just wasn't sure if I should do that with this pull request or separately.

You can do that in here, it just needs to be a separate commit.

Also I was really tempted to improve your package so I went right ahead and did it for you :rofl: 

```diff
diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
index 37ddcd03a94..3d428a5ac58 100644
--- a/pkgs/servers/headphones/default.nix
+++ b/pkgs/servers/headphones/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, python2 }:
+{ stdenv, fetchFromGitHub, python2, makeWrapper }:
 
-stdenv.mkDerivation rec {
+python2.pkgs.buildPythonApplication rec {
   name = "headphones-${version}";
   version = "0.5.19";
 
@@ -11,15 +11,18 @@ stdenv.mkDerivation rec {
     sha256 = "0z39gyan3ksdhnjxxs7byamrzmrk8cn15g300iqigzvgidff1lq0";
   };
 
+  dontBuild = true;
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ python2 ];
 
   installPhase = ''
     mkdir -p $out
     cp -R * $out/
-    mkdir $out/bin
-    echo -e "#!/usr/bin/env sh\n${python2}/bin/python $out/Headphones.py \$*" > $out/bin/headphones
-    chmod +x $out/bin/headphones
-    echo "v${version}" >> $out/version.txt
+
+    mkdir -p $out/bin
+    makeWrapper $out/Headphones.py $out/bin/headphones
   '';
 
   meta = with stdenv.lib; {
```

Using `buildPythonApplication` will do some nice stuff for python specific packaging such as automatically patching the shebangs, etc.
