From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] guitone: fix qmake4Hook build pass guitone.pro which was removed in 9a8a4b6
Date: Sun, 17 Jul 2016 15:00:05 +0000
Message-ID: <17043.patch.2d529cfebb72@nixpkgs.nixlore.dev>
In-Reply-To: <17043@nixpkgs.nixlore.dev>
References: <17043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17043/commits/2d529cfebb720ebdbc4ca9b794887940c5ef0f5f
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/guitone/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/guitone/default.nix b/pkgs/applications/version-management/guitone/default.nix
index 8731cbfde19b..8f8750b98c22 100644
--- a/pkgs/applications/version-management/guitone/default.nix
+++ b/pkgs/applications/version-management/guitone/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ qt4 qmake4Hook pkgconfig graphviz ];
 
+  qmakeFlags = [ "guitone.pro" ];
+
   meta = {
     description = "Qt4 based GUI for monotone";
     homepage = http://guitone.thomaskeller.biz;
