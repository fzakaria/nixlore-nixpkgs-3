From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] dmd: fix missing man pages
Date: Wed, 30 Dec 2026 13:22:48 +0000
Message-ID: <609424.patch.4024ccc74886@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/4024ccc748865f181bb964991e36fd66b068fec6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/dm/dmd/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
index 4d033bbba9f3..359e4c46566b 100644
--- a/pkgs/by-name/dm/dmd/generic.nix
+++ b/pkgs/by-name/dm/dmd/generic.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 ${pathToDmd} $out/bin/dmd
 
-    installManPage dmd/docs/man/man*/*
+    installManPage dmd/compiler/docs/man/man*/*
 
     mkdir -p $out/include/dmd
     cp -r {dmd/druntime/import/*,phobos/{std,etc}} $out/include/dmd/
