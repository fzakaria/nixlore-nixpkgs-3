From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Test to print a warning
Date: Tue, 24 Jan 2017 14:25:12 +0000
Message-ID: <22096.patch.a4301209b1bd@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/a4301209b1bd3d540b77c09719ae60a24525d32e
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 315c33a462c6..7215dfc81bf6 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -86,6 +86,10 @@ in
 
   config = {
 
+    warnings = [
+      "NixOS deprecated"
+    ];
+
     system = {
       # These defaults are set here rather than up there so that
       # changing them would not rebuild the manual
