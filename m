From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] monodevelop: mark broken
Date: Fri, 21 Sep 2018 09:17:32 +0000
Message-ID: <47108.patch.6b4abb9fa743@nixpkgs.nixlore.dev>
In-Reply-To: <47108@nixpkgs.nixlore.dev>
References: <47108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47108/commits/6b4abb9fa74368fb0760f59ab9c70c9e1657f0ed
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build has failed since 2018-03-08
cc maintainer @obadz
---
 pkgs/applications/editors/monodevelop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/monodevelop/default.nix b/pkgs/applications/editors/monodevelop/default.nix
index 69e102f20775..cccfddfe7937 100644
--- a/pkgs/applications/editors/monodevelop/default.nix
+++ b/pkgs/applications/editors/monodevelop/default.nix
@@ -76,5 +76,6 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     platforms = platforms.linux;
     maintainers = with maintainers; [ obadz ];
+    broken = true; # 2018-09-21, build has failed since 2018-03-08
   };
 }
