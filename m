From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: add writeGo[Bin]
Date: Sat, 28 Jun 2025 06:47:21 +0000
Message-ID: <420707.patch.a8fa509b7fd1@nixpkgs.nixlore.dev>
In-Reply-To: <420707@nixpkgs.nixlore.dev>
References: <420707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420707/commits/a8fa509b7fd1d771433688d6639564c78e9bd711
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 19 +++++++++++++
 pkgs/build-support/writers/test.nix    | 39 ++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 512bd42b7fc8..a21dbb6f5e70 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1046,6 +1046,25 @@ rec {
 
   writeLuaBin = name: writeLua "/bin/${name}";
 
+  writeGo =
+    name:
+    {
+      makeWrapperArgs ? [ ],
+      go ? pkgs.go,
+      goArgs ? [ ],
+      strip ? true,
+    }:
+    makeBinWriter {
+      compileScript = ''
+        cp "$contentPath" tmp.go
+        export HOME=$NIX_BUILD_TOP/.home
+        ${go}/bin/go build ${lib.escapeShellArgs goArgs} -o "$out" tmp.go
+      '';
+      inherit makeWrapperArgs strip;
+    } name;
+
+  writeGoBin = name: writeGo "/bin/${name}";
+
   writeRust =
     name:
     {
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 83a9c69ab799..853349fea38f 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -52,6 +52,8 @@ let
     writeRscript
     writeRscriptBin
     writeRuby
+    writeGo
+    writeGoBin
     writeRust
     writeRustBin
     writeText
@@ -132,6 +134,18 @@ recurseIntoAttrs {
       ''
     );
 
+    go = expectSuccessBin (
+      writeGoBin "test-writers-go-bin" { } ''
+        package main
+
+        import "fmt"
+
+        func main() {
+            fmt.Println("success")
+        }
+      ''
+    );
+
     rust = expectSuccessBin (
       writeRustBin "test-writers-rust-bin" { } ''
         fn main(){
@@ -683,6 +697,31 @@ recurseIntoAttrs {
         ''
     );
 
+    go = expectSuccess (
+      writeGo "test-writers-wrapping-go"
+        {
+          makeWrapperArgs = [
+            "--set"
+            "ThaigerSprint"
+            "Thailand"
+          ];
+        }
+        ''
+          package main
+
+          import (
+            "fmt"
+            "os"
+          )
+
+          func main() {
+            if os.Getenv("ThaigerSprint") == "Thailand" {
+              fmt.Println("success")
+            }
+          }
+        ''
+    );
+
     rust = expectSuccess (
       writeRust "test-writers-wrapping-rust"
         {
