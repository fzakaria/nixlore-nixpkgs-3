From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/48] Documentation with examples that compile
Date: Thu, 02 Nov 2017 20:08:31 +0000
Message-ID: <31150.patch.c21a2416f5c6@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/c21a2416f5c6aa60ea375e84145c2a34e1d4fb8d
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 55 +++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 2d231656cc9d..fed279a6544a 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -143,16 +143,24 @@ Starting from that file, one can add more overrides, to add features
 or build inputs, as follows:
 
 ```
-let
-  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};
-  overrides = defaultOverrides // {
-    hello = attrs: {
-      buildInputs = [ myPackage ];
+with import <nixpkgs> {};
+let kernel = buildPlatform.parsed.kernel.name;
+    abi = buildPlatform.parsed.abi.name;
+    helo_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "helo";
+      version = "0.1.0";
+      authors = [ "pe@pijul.org <pe@pijul.org>" ];
+      src = ./.;
+      inherit dependencies buildDependencies features;
     };
-  };
 in
-
-hello_0_1_0.override { crateOverrides = overrides; }
+rec {
+  helo_0_1_0 = (helo_0_1_0_ {}).override {
+    crateOverrides = defaultCrateOverrides // {
+      helo = attrs: { buildInputs = [ openssl ]; };
+    };
+  };
+}
 ```
 
 Here, `crateOverrides` is expected to be a attribute set, where the
@@ -167,18 +175,29 @@ the override above can be read, as in the following example, which
 patches the derivation:
 
 ```
-let
-  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};
-  overrides = defaultOverrides // {
-    imaginary-timezone-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "1.0")  {
-      postPatch = ''
-        substituteInPlace lib/zoneinfo.rs \
-          --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-      '';
+with import <nixpkgs> {};
+let kernel = buildPlatform.parsed.kernel.name;
+    abi = buildPlatform.parsed.abi.name;
+    helo_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "helo";
+      version = "0.1.0";
+      authors = [ "pe@pijul.org <pe@pijul.org>" ];
+      src = ./.;
+      inherit dependencies buildDependencies features;
     };
-  };
 in
-hello_0_1_0.override { crateOverrides = overrides; }
+rec {
+  helo_0_1_0 = (helo_0_1_0_ {}).override {
+    crateOverrides = defaultCrateOverrides // {
+      helo = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "1.0")  {
+        postPatch = ''
+          substituteInPlace lib/zoneinfo.rs \
+            --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+        '';
+      };
+    };
+  };
+}
 ```
 
 
