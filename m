From: "Zack Grannan" <zgrannan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Move gtk3 to buildInputs
Date: Wed, 08 Aug 2018 01:12:28 +0000
Message-ID: <44652.patch.7bc72899cb65@nixpkgs.nixlore.dev>
In-Reply-To: <44652@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652/commits/7bc72899cb65cad2f4bf6eb319256dfc28eacf74
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 1b89b6c206f7..46ca1371b00d 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -68,9 +68,9 @@ in stdenv.mkDerivation {
 
   inherit src;
 
-  nativeBuildInputs = [ gtk3 wrapGAppsHook ];
+  nativeBuildInputs = [ wrapGAppsHook ];
 
-  buildInputs = [ dpkg makeWrapper ];
+  buildInputs = [ dpkg gtk3 makeWrapper ];
 
   unpackPhase = "true";
   installPhase = ''
