From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/rust: document getting Cargo.lock from finalAttrs
Date: Sat, 19 Dec 2026 23:08:47 +0000
Message-ID: <604845.patch.7eb700908610@nixpkgs.nixlore.dev>
In-Reply-To: <604845@nixpkgs.nixlore.dev>
References: <604845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604845/commits/7eb7009086107ff53d3a443eef409502744b00a4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 48c395f482d0..594631d0e5b3 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -164,12 +164,14 @@ rustPlatform.buildRustPackage {
 If the upstream source repository lacks a `Cargo.lock` file, you must add one
 to `src`, as it is essential for building a Rust package. Setting
 `cargoLock.lockFile` or `cargoLock.lockFileContents` will not automatically add
-a `Cargo.lock` file to `src`. A straightforward solution is to use:
+a `Cargo.lock` file to `src`. Reusing `cargoLock.lockFile` through `finalAttrs`
+makes `Cargo.lock` overridable using `overrideAttrs`. A straightforward solution
+is to use:
 
 ```nix
 {
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 }
 ```
