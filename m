From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go: Fixes compilation on OSX
Date: Sun, 30 Aug 2015 14:21:17 +0000
Message-ID: <9558.patch.18402cae4314@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558/commits/18402cae43149159e454a2cc1f0369bd5bcbd148
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.5.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/go/1.5.nix b/pkgs/development/compilers/go/1.5.nix
index dfa5ca700a2a..0d335568cef7 100644
--- a/pkgs/development/compilers/go/1.5.nix
+++ b/pkgs/development/compilers/go/1.5.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation rec {
     sed -i '/TestSystemRoots/areturn' src/crypto/x509/root_darwin_test.go
 
     touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
+
+    # Hack, dsymutil is an empty shim in the Darwin stdenv but we need it here
+    mkdir tmp
+    ln -s /usr/bin/dsymutil tmp/dsymutil
+    export PATH="$PWD/tmp:$PATH"
   '';
 
   patches = [
