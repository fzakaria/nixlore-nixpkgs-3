From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: Fix broken build due to gcc 4.8 bugs
Date: Sun, 27 Apr 2014 03:46:10 +0000
Message-ID: <2418.patch.5cfeb51fa1fe@nixpkgs.nixlore.dev>
In-Reply-To: <2418@nixpkgs.nixlore.dev>
References: <2418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2418/commits/5cfeb51fa1fef17510f9146e21916b13ad0251b7
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/go/default.nix b/pkgs/development/compilers/go/default.nix
index 9e74643e161f..a647ce13d11d 100644
--- a/pkgs/development/compilers/go/default.nix
+++ b/pkgs/development/compilers/go/default.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation {
     sed -i 's,/bin/pwd,'"`type -P pwd`", src/pkg/os/os_test.go
     # Disable the hostname test
     sed -i '/TestHostname/areturn' src/pkg/os/os_test.go
+    # Fix gcc 4.8 error: http://code.google.com/p/go/source/detail?r=419dcca62a3d
+    sed -i 's,for(o=0; o<sizeof(f->sym); o++),for(o=0; o<nelem(f->sym); o++),' src/cmd/cc/funct.c
+    # Fix gcc 4.8 error: https://code.google.com/p/go/source/detail?r=8b13b2ec6b18
+    sed -i 's/args := p.gccCmd()/args := append(p.gccCmd(), "-Wsystem-headers")/g' src/cmd/cgo/gcc.go
   '';
 
   patches = [ ./cacert.patch ];
