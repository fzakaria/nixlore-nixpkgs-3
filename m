From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wheelwizard: 2.6.4 -> 2.6.16
Date: Sun, 13 Dec 2026 02:05:04 +0000
Message-ID: <601636.patch.0ef21e56d8d8@nixpkgs.nixlore.dev>
In-Reply-To: <601636@nixpkgs.nixlore.dev>
References: <601636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601636/commits/0ef21e56d8d8798c1ea3db8a7a47ec4bafec6e2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/wheelwizard/deps.json   | 9 +++++++--
 pkgs/by-name/wh/wheelwizard/package.nix | 4 ++--
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/wheelwizard/deps.json b/pkgs/by-name/wh/wheelwizard/deps.json
index ba49e09ecf0a..ee66316d5bf0 100644
--- a/pkgs/by-name/wh/wheelwizard/deps.json
+++ b/pkgs/by-name/wh/wheelwizard/deps.json
@@ -544,10 +544,15 @@
     "version": "0.94.1",
     "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
   },
+  {
+    "pname": "Tomlyn",
+    "version": "0.20.0",
+    "hash": "sha256-BGEzKBaxmeHQgr80k8xbTFzpDcMvy+oUsb3vQptQS5E="
+  },
   {
     "pname": "YamlDotNet",
-    "version": "17.1.0",
-    "hash": "sha256-Zdlw62rVud2U94BQKqrp5OFQiDcQ9rRrKeaVnNxREjY="
+    "version": "18.1.2",
+    "hash": "sha256-lurr95Z1uKE+bErdheH6HjJ62ulQrO7cwAj9RtcNM88="
   },
   {
     "pname": "ZstdSharp.Port",
diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index c7bb8c14e7cf..e5d6bd83d641 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "wheelwizard";
-  version = "2.6.4";
+  version = "2.6.16";
 
   src = fetchFromGitHub {
     owner = "TeamWheelWizard";
     repo = "WheelWizard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4jd+SJ4WL//Gqlg+HJOlrMaf/grsG9I5CjI40GxJ8Hw=";
+    hash = "sha256-cih999OHR02jw12z1NmKxP9tvWpFT1H8fjuu6vowkdw=";
   };
   postPatch = ''
     rm .config/dotnet-tools.json
