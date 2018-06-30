From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] disable tests
Date: Sat, 30 Jun 2018 09:35:35 +0000
Message-ID: <42810.patch.00a61c4f24eb@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810/commits/00a61c4f24ebb615a22c45d488eb5528d0197704
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/distrobuilder/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
index 559c1e497592..83a340348c8e 100644
--- a/pkgs/tools/virtualization/distrobuilder/default.nix
+++ b/pkgs/tools/virtualization/distrobuilder/default.nix
@@ -27,10 +27,6 @@ buildGoPackage rec {
   '';
   nativeBuildInputs = [ pkgconfig makeWrapper ];
 
-  doCheck = true;
-  preCheck = ''
-    export PATH=$PATH:${binPath}
-  '';
   meta = with stdenv.lib; {
     description = "System container image builder for LXC and LXD";
     homepage = "https://github.com/lxc/distrobuilder";
