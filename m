From: "Ji-Haeng Huh" <jhhuh.note@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lsof-4.89 : change 'stdenv.libc' to 'stdenv.cc.libc'
Date: Tue, 04 Oct 2016 13:56:05 +0000
Message-ID: <19222.patch.86dc8ad0fd65@nixpkgs.nixlore.dev>
In-Reply-To: <19222@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222/commits/86dc8ad0fd6526fe9d8cab77482dc22e7ac67b70
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/lsof/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
index c1ffece5a793..37e5ae6f7105 100644
--- a/pkgs/development/tools/misc/lsof/default.nix
+++ b/pkgs/development/tools/misc/lsof/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     # Stop build scripts from searching global include paths
-    export LSOF_INCLUDE=${stdenv.libc}/include
+    export LSOF_INCLUDE=${stdenv.cc.libc}/include
     ./Configure -n ${if stdenv.isDarwin then "darwin" else "linux"}
   '';
   
