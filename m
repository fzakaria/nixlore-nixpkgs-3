From: "dipinhora" <dipin@sendence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] all-packages: pass along llvm for cc-wrapper.
Date: Thu, 06 Oct 2016 22:15:06 +0000
Message-ID: <19312.patch.05af48000a23@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312/commits/05af48000a23c69b98d6f3156b43c261185c5a2b
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55e3844d8cdc..6e0ac2b73729 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5191,6 +5191,7 @@ in
     isGNU = baseCC.isGNU or false;
     isClang = baseCC.isClang or false;
     inherit libc extraBuildCommands;
+    llvm = baseCC.llvm or null;
   };
 
   wrapCC = wrapCCWith (callPackage ../build-support/cc-wrapper) stdenv.cc.libc "";
