From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] stdenv/adapters: Ensure all build inputs are propagated?
Date: Sat, 28 Oct 2017 00:07:10 +0000
Message-ID: <30882.patch.5664410a728e@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/5664410a728eea115472a133ee6e81612c3161dc
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 3090b6283e93..46dbd81d2750 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -74,8 +74,15 @@ rec {
     };
   in stdenv // {
     mkDerivation =
-      { nativeBuildInputs ? []
+      { buildInputs ? [], nativeBuildInputs ? []
+      , propagatedBuildInputs ? [], propagatedNativeBuildInputs ? []
       , selfNativeBuildInput ? args.crossAttrs.selfNativeBuildInput or false
+      , depsBuildBuild ? [], depsBuildTarget ? [], __depsHostHost ? []
+      , __depsBuildBuildPropagated ? []
+      , __depsBuildTargetPropagated ? []
+      , __depsHostHostPropagated ? []
+      , __depsTargetTarget ? []
+      , __depsTargetTargetPropagated ? []
       , ...
       } @ args:
 
@@ -97,6 +104,16 @@ rec {
             ++ stdenv.lib.optional (hostPlatform.isAarch64 || hostPlatform.libc == "musl") pkgs.updateAutotoolsGnuConfigScriptsHook
             ;
 
+          # Cross-linking dynamic libraries, every buildInput should
+          # be propagated because ld needs the -rpath-link to find
+          # any library needed to link the program dynamically at
+          # loader time. ld(1) explains it.
+          buildInputs = [];
+          propagatedBuildInputs =
+            propagatedBuildInputs ++ buildInputs ++ __depsBuildTargetPropagated ++ __depsHostHostPropagated ++ __depsTargetTarget ++
+            depsBuildBuild ++ depsBuildTarget ++ __depsHostHost ++ __depsBuildBuildPropagated ++ __depsTargetTargetPropagated;
+          propagatedNativeBuildInputs = propagatedNativeBuildInputs;
+
           crossConfig = hostPlatform.config;
         } // args.crossAttrs or {});
   };
