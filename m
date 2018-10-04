From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:23 +0000
Message-ID: <47856.patch.ceca3f610b91@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/ceca3f610b91c7ef13a2514c920450f8f473a829
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/infiniband-diags/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/infiniband-diags/default.nix b/pkgs/tools/networking/infiniband-diags/default.nix
index fbca48fa17c8..d49dc3dc1b26 100644
--- a/pkgs/tools/networking/infiniband-diags/default.nix
+++ b/pkgs/tools/networking/infiniband-diags/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--with-perl-installdir=\${out}/lib/perl5/site_perl" "--sbindir=\${out}/bin" ];
 
   postInstall = ''
-    rmdir $out/var/run $out/var
+    rmdir $out/run $out/var
   '';
 
   postFixup = ''
