From: "s3-odara" <haruta@s3-odara.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs: disable pythonMetadataCheckPhase for fernet_key
Date: Fri, 25 Dec 2026 10:42:21 +0000
Message-ID: <607179.patch.687b586ecc6d@nixpkgs.nixlore.dev>
In-Reply-To: <607179@nixpkgs.nixlore.dev>
References: <607179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607179/commits/687b586ecc6d2803935f02a4f7a3882c0e58b203
X-GitHub-Login: s3-odara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity-cli (Gemini Neon medium)
---
 pkgs/by-name/au/autopush-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index e1368e2da699..6e167e5e6d93 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -28,6 +28,9 @@ let
 
       format = "other";
 
+      # custom installPhase doesn't install .dist-info/METADATA
+      dontCheckPythonMetadata = true;
+
       # this would run the upstream docker makefile
       dontBuild = true;
 
