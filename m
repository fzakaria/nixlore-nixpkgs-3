From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tblgen rebase
Date: Sun, 20 Dec 2026 16:23:50 +0000
Message-ID: <605112.patch.6d6ae87ac226@nixpkgs.nixlore.dev>
In-Reply-To: <605112@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112/commits/6d6ae87ac2268a7b1fc0e4a0c5d3d9f0068bc702
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/tblgen.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index f144b278c39e..96cb654d58bc 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -124,7 +124,11 @@ let
       cp "''${targets[@]/#/bin/}" $out/bin
     '';
 
-    meta = llvm_meta;
+    meta = llvm_meta // {
+      description = "Target description to C++ code generator for LLVM";
+      longDescription = "Help humans develop and maintain records of domain-specific information, by writing flexible descriptions and for common features of these records to be factored out, reducing the amount of duplication in the description, and the chance of error, making it easier to structure domain-specific information.";
+      homepage = "https://llvm.org/docs/TableGen/";
+    };
   });
 in
 self
