From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 17:26:21 +0000
Message-ID: <83793.patch.7aacf5f93aec@nixpkgs.nixlore.dev>
In-Reply-To: <83793@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793/commits/7aacf5f93aec2b0bcc5cd9dac04bc8ea27ac49c3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static builds propagate all buildInputs resulting in a
`nix-support/propagated-build-inputs` for nearly every package,
retaining references to the entire build-closure. To avoid this, one
needs to add "dev" outputs to the package.

This commit forces "dev" outputs in case of static builds. That is,
static builds will fail to build without a functioning "dev" output.

This will break packages that require the `propagated-build-inputs` file
in the main output. An example here are Python packages.

https://github.com/NixOS/nixpkgs/issues/83667
---
 pkgs/top-level/static.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index c7db64b99f6f..03a6f3ef4509 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -14,7 +14,7 @@ self: super: let
   inherit (super.stdenvAdapters) makeStaticBinaries
                                  makeStaticLibraries
                                  propagateBuildInputs;
-  inherit (super.lib) foldl optional flip id composeExtensions optionalAttrs;
+  inherit (super.lib) foldl optional flip id composeExtensions optionalAttrs any;
   inherit (super) makeSetupHook;
 
   # Best effort static binaries. Will still be linked to libSystem,
@@ -31,7 +31,19 @@ self: super: let
     });
   };
 
-  staticAdapters = [ makeStaticLibraries propagateBuildInputs ]
+
+  # Force a "dev" output for static builds to avoid unwanted build-time noise in "out".
+  # Add a "dev" output for static builds in case there are `propagatedBuildInputs`.
+  # Do not add "dev" if it already exists.
+  addDevOutput = stdenv: stdenv // {
+    mkDerivation = args: stdenv.mkDerivation (args // optionalAttrs ((args.propagatedBuildInputs or []) != []) {
+      outputs = if args ? outputs then
+        args.outputs ++ optional (!(any (x: x=="dev") args.outputs)) "dev"
+      else [ "out" "dev" ];
+    });
+  };
+
+  staticAdapters = [ makeStaticLibraries addDevOutput propagateBuildInputs ]
 
     # Apple does not provide a static version of libSystem or crt0.o
     # So we can’t build static binaries without extensive hacks.
