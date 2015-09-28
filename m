From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27: ensure multiprocessing being built with darwin sandbox
Date: Mon, 28 Sep 2015 07:33:39 +0000
Message-ID: <10111.patch.fce75486def6@nixpkgs.nixlore.dev>
In-Reply-To: <10111@nixpkgs.nixlore.dev>
References: <10111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10111/commits/fce75486def627997a0f6d1155b5739235cc10a8
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/2.7/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 6f951bc28370..a14cee54cd52 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -80,6 +80,7 @@ let
     "ac_cv_func_bind_textdomain_codeset=yes"
   ] ++ optionals stdenv.isDarwin [
     "--disable-toolbox-glue"
+    "ac_cv_posix_semaphores_enabled=yes"
   ];
 
   postConfigure = if stdenv.isCygwin then ''
