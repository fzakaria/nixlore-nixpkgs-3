From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/76] llvmPackages.tblgen: Add meta
Date: Thu, 19 Nov 2026 16:44:47 +0000
Message-ID: <590520.patch.c219bdaf6aa5@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/c219bdaf6aa58ba65c7dff63ef672c69f3e8d192
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: whispers <vcs@whispers.systems>
---
 pkgs/development/compilers/llvm/common/tblgen.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 3f35595491f1..96cb654d58bc 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -123,6 +123,12 @@ let
       mkdir -p $out/bin
       cp "''${targets[@]/#/bin/}" $out/bin
     '';
+
+    meta = llvm_meta // {
+      description = "Target description to C++ code generator for LLVM";
+      longDescription = "Help humans develop and maintain records of domain-specific information, by writing flexible descriptions and for common features of these records to be factored out, reducing the amount of duplication in the description, and the chance of error, making it easier to structure domain-specific information.";
+      homepage = "https://llvm.org/docs/TableGen/";
+    };
   });
 in
 self
