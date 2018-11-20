From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] msbuild: init at 15.8
Date: Tue, 20 Nov 2018 21:46:32 +0000
Message-ID: <50842.c440440731@nixpkgs.nixlore.dev>
In-Reply-To: <50842@nixpkgs.nixlore.dev>
References: <50842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50842#issuecomment-440440731
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bit back I was looking at your original pr and applied some of @samueldr feedback.
Almost died in a stash but here it is :smile: 

```diff
diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
index 781f5b1c524..93d19fb047c 100644
--- a/pkgs/development/tools/build-managers/msbuild/default.nix
+++ b/pkgs/development/tools/build-managers/msbuild/default.nix
@@ -14,15 +14,21 @@ stdenv.mkDerivation rec {
   dontConfigure = true;
   dontBuild = true;
 
-  unpackPhase = "dpkg-deb -x $src .";
-  installPhase = ''
-    substituteInPlace usr/bin/msbuild --replace /usr/bin/mono ${mono}/bin/mono --replace /usr/lib/mono/msbuild/15.0/bin/MSBuild.dll '$(dirname $0)/../usr/lib/mono/msbuild/15.0/bin/MSBuild.dll'
+  unpackPhase = "dpkg-deb -x $src build";
+  installPhase = "
+    (
+    cd build
     mv usr/bin .
-    mkdir -p $out
-    cp -r ./bin ./usr $out
-    cp -rs ${mono}/lib/mono/msbuild/15.0/bin/Roslyn $out/usr/lib/mono/msbuild/15.0/bin/Roslyn
-    cp -rs ${mono}/lib/mono/4.5 $out/usr/lib/mono/4.5
-  '';
+    mv usr/lib .
+    rm -rf usr
+    )
+    cp -r build/ $out
+
+    substituteInPlace $out/bin/msbuild --replace /usr/bin/mono ${mono}/bin/mono --replace /usr/lib/mono/msbuild/15.0/bin/MSBuild.dll $out/lib/mono/msbuild/15.0/bin/MSBuild.dll
+
+    ln -s ${mono}/lib/mono/msbuild/15.0/bin/Roslyn $out/lib/mono/msbuild/15.0/bin/Roslyn
+    ln -s ${mono}/lib/mono/4.5 $out/lib/mono/4.5
+  ";
 
   meta = with stdenv.lib; {
     description = "The Microsoft Build Engine (MSBuild) is the build platform for .NET and Visual Studio";

```

Main things addressed if I recall correctly were:

- Symlink instead of copying stuff from mono
- No `usr` in `$out`
- Bring in the env-vars file

Also didn't include anything from `share/doc/` because it didn't look useful.
