From: "Pavel Chuprikov" <pschuprikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clang_complete (vim): fix multiple clang outputs
Date: Sat, 22 Sep 2018 16:33:06 +0000
Message-ID: <47171.patch.71bf86d05670@nixpkgs.nixlore.dev>
In-Reply-To: <47171@nixpkgs.nixlore.dev>
References: <47171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47171/commits/71bf86d056700fc62b9771d5b7a68fbb25de9e43
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Clang-specific headers and dynamic libraries now go to different outputs,
  and clang_complete must be able to find both
---
 pkgs/misc/vim-plugins/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index bc4f0faefb40..b562111b2a02 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -101,6 +101,9 @@ with generated;
     preFixup = ''
       substituteInPlace "$out"/share/vim-plugins/clang_complete/plugin/clang_complete.vim \
         --replace "let g:clang_library_path = '' + "''" + ''" "let g:clang_library_path='${llvmPackages.clang.cc.lib}/lib/libclang.so'"
+
+      substituteInPlace "$out"/share/vim-plugins/clang_complete/plugin/libclang.py \
+        --replace "/usr/lib/clang" "${llvmPackages.clang.cc}/lib/clang"
     '';
   });
 
