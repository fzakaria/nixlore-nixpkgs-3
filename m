From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sun, 02 Sep 2018 02:27:12 +0000
Message-ID: <43680.rc214526967@nixpkgs.nixlore.dev>
In-Reply-To: <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r214526967
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  dontBuild = true;
> +
> +  unpackPhase = "dpkg-deb -x $src .";
> +  installPhase = "
> +    substituteInPlace usr/bin/msbuild --replace /usr/bin/mono ${mono}/bin/mono --replace /usr/lib/mono/msbuild/15.0/bin/MSBuild.dll '$(dirname $0)/../usr/lib/mono/msbuild/15.0/bin/MSBuild.dll'
> +    mv usr/bin .
> +    cp -r . $out
> +    rm $out/env-vars

Extracting to a subdirectory instead of into cwd wouldn't bring in the env-vars file.

A simple fix, using a subshell, which doesn't change your commands too much

```diff
diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
index 08931b2edfc..28d42fa07da 100644
--- a/pkgs/development/tools/build-managers/msbuild/default.nix
+++ b/pkgs/development/tools/build-managers/msbuild/default.nix
@@ -14,12 +14,14 @@ stdenv.mkDerivation rec {
   dontConfigure = true;
   dontBuild = true;
 
-  unpackPhase = "dpkg-deb -x $src .";
+  unpackPhase = "dpkg-deb -x $src build";
   installPhase = "
+    (
+    cd build
     substituteInPlace usr/bin/msbuild --replace /usr/bin/mono ${mono}/bin/mono --replace /usr/lib/mono/msbuild/15.0/bin/MSBuild.dll '$(dirname $0)/../usr/lib/mono/msbuild/15.0/bin/MSBuild.dll'
     mv usr/bin .
-    cp -r . $out
-    rm $out/env-vars
+    )
+    cp -r build/ $out
     cp -r ${mono}/lib/mono/msbuild/15.0/bin/Roslyn $out/usr/lib/mono/msbuild/15.0/bin/Roslyn
     cp -r ${mono}/lib/mono/4.5 $out/usr/lib/mono/4.5
   ";

```
