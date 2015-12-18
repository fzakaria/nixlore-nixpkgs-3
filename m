From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: disable more tests on darwin
Date: Fri, 18 Dec 2015 07:33:37 +0000
Message-ID: <11803.patch.dc6f8ba358ae@nixpkgs.nixlore.dev>
In-Reply-To: <11803@nixpkgs.nixlore.dev>
References: <11803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11803/commits/dc6f8ba358aec472e35c88b198e4bc1253ecd16f
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.4.nix | 4 ++++
 pkgs/development/compilers/go/1.5.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
index d25001697443..5cf576d98bc0 100644
--- a/pkgs/development/compilers/go/1.4.nix
+++ b/pkgs/development/compilers/go/1.4.nix
@@ -80,6 +80,10 @@ stdenv.mkDerivation rec {
 
     sed -i '/TestCgoExternalThreadSIGPROF/areturn' src/runtime/crash_cgo_test.go
 
+    sed -i '/TestGoVerify/areturn' src/crypto/x509/verify_test.go
+    sed -i '/TestClientInsecureTransport/areturn' src/net/http/client_test.go
+    sed -i '/TestExtraFiles/areturn' src/os/exec/exec_test.go
+
     touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
   '';
 
diff --git a/pkgs/development/compilers/go/1.5.nix b/pkgs/development/compilers/go/1.5.nix
index 32ae3ad0adc4..5f853320de5f 100644
--- a/pkgs/development/compilers/go/1.5.nix
+++ b/pkgs/development/compilers/go/1.5.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation rec {
 
     sed -i '/TestDisasmExtld/areturn' src/cmd/objdump/objdump_test.go
 
+    sed -i '/TestGoVerify/areturn' src/crypto/x509/verify_test.go
+    sed -i '/TestClientInsecureTransport/areturn' src/net/http/client_test.go
+    sed -i '/TestExtraFiles/areturn' src/os/exec/exec_test.go
+
     touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
   '';
 
