From: "Valerio Besozzi" <valebes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: 1.1.1 -> 1.2-rc2
Date: Mon, 26 Aug 2019 17:33:18 +0000
Message-ID: <67515.patch.3797f804ad42@nixpkgs.nixlore.dev>
In-Reply-To: <67515@nixpkgs.nixlore.dev>
References: <67515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67515/commits/3797f804ad427799b648387884e3606558a23b01
X-GitHub-Login: valebes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 12427b912654..5d014699dc1c 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sway";
-  version = "1.1.1";
+  version = "1.2-rc2";
 
   src = fetchFromGitHub {
     owner = "swaywm";
     repo = "sway";
     rev = version;
-    sha256 = "0yhn9zdg9mzfhn97c440lk3pw6122nrhx0is5sqmvgr6p814f776";
+    sha256 = "0s1wh1ssigq327mh77n41lska65pslvlazgcy286awd81wgilw06";
   };
 
   patches = [
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage    = https://swaywm.org;
     license     = licenses.mit;
     platforms   = platforms.linux;
-    maintainers = with maintainers; [ primeos synthetica ];
+    maintainers = with maintainers; [ primeos synthetica valebes ];
   };
 }
