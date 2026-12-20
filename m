From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llvmPackages.tblgen: Add meta
Date: Sun, 20 Dec 2026 16:23:48 +0000
Message-ID: <605112.patch.155267ea50d8@nixpkgs.nixlore.dev>
In-Reply-To: <605112@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112/commits/155267ea50d85ab0a1076eba17b471f5d82e6e90
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162348.iQ6vcvqRCujYiwI_qky40HLg5k5eBW7Js9zb066zhJQ@z>

---
 pkgs/development/compilers/llvm/common/tblgen.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 3f35595491f1..f144b278c39e 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -123,6 +123,8 @@ let
       mkdir -p $out/bin
       cp "''${targets[@]/#/bin/}" $out/bin
     '';
+
+    meta = llvm_meta;
   });
 in
 self
