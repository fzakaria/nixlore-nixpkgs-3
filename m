From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DFHack cannot initialize Ruby plugin
Date: Fri, 21 Aug 2020 17:14:23 +0000
Message-ID: <56485.c678398062@nixpkgs.nixlore.dev>
In-Reply-To: <56485@nixpkgs.nixlore.dev>
References: <56485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56485#issuecomment-678398062
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the real reason this happens is because `dfhack` loads `libruby.so` from the `hack` subdirectory: https://github.com/DFHack/dfhack/blob/217535decbc38709cb0870530cf796a9e438b52f/plugins/ruby/ruby.cpp#L333.

The following diff fixes this:

```diff
diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index bd37f6180b1..9772074fb91 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildEnv, lib, fetchFromGitHub, cmake, writeScriptBin
-, perl, XMLLibXML, XMLLibXSLT, zlib
+, perl, XMLLibXML, XMLLibXSLT, zlib, ruby
 , enableStoneSense ? false,  allegro5, libGLU, libGL
 , enableTWBT ? true, twbt
 , SDL
@@ -127,6 +127,10 @@ let
     cmakeFlags = [ "-DDFHACK_BUILD_ARCH=${arch}" "-DDOWNLOAD_RUBY=OFF" ]
               ++ lib.optionals enableStoneSense [ "-DBUILD_STONESENSE=ON" "-DSTONESENSE_INTERNAL_SO=OFF" ];
 
+    postInstall = ''
+      ln -s ${ruby}/lib/libruby-*.so $out/hack/libruby.so
+    '';
+
     enableParallelBuilding = true;
   };
 in
```

(I don't know why `libruby.so` is versioned in the filename as well as the extension, but that is why a `*` glob is necessary there.)

I have a few Dwarf Fortress/`dfhack` improvements cooking up that I plan to PR Soon™, with this being one of them.
