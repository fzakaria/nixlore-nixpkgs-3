From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] sabnzbd: fixup
Date: Sun, 09 Oct 2016 00:46:46 +0000
Message-ID: <19374.patch.0e6a509683c5@nixpkgs.nixlore.dev>
In-Reply-To: <19374@nixpkgs.nixlore.dev>
References: <19374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19374/commits/0e6a509683c5967e9b464ed29d7f8ccfe01e941c
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to remove the colon when changing from --prefix to --set.

(cherry picked from commit f3d7afa86d8bda6e0ef8aa9def6475ab5b0e6bf5)
---
 pkgs/servers/sabnzbd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index 382e8de224c7..14f28c37696f 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -20,7 +20,7 @@ in stdenv.mkDerivation rec {
     mkdir $out/bin
     echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
     chmod +x $out/bin/sabnzbd
-    wrapProgram $out/bin/sabnzbd --set PATH : ${path}
+    wrapProgram $out/bin/sabnzbd --set PATH ${path}
   '';
 
   meta = with stdenv.lib; {
