From: "Felix Breidenstein" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] home-assistant: Change 'patchPhase' to 'postPatch'
Date: Tue, 09 Jan 2018 22:31:22 +0000
Message-ID: <33675.patch.2d3d6003faa2@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675/commits/2d3d6003faa27b5c1ba4e575777dd1063c43d178
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 8687696a3797..7f11208f890a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -12,7 +12,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "164a87dh4zxw1a5nmlgwjc1nls0d4jjhdy5pzz43pgnwhhflbph3";
   };
 
-  patchPhase = ''
+  postPatch = ''
 	sed -i 's/yarl==/yarl>=/' setup.py
 	sed -i 's/aiohttp==/aiohttp>=/' setup.py
   '';
