From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:32 +0000
Message-ID: <568040.patch.a5ae3f2fb668@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040/commits/a5ae3f2fb6689d9e5a8ce5781a2262b66654ed71
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/browser.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 269f858ef235..e4c03c7a8d9f 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -122,5 +122,12 @@ mkChromiumDerivation (base: rec {
       "x86_64-linux"
     ];
     timeout = 172800; # 48 hours (increased from the Hydra default of 10h)
+    identifiers.cpeParts = {
+      vendor = "google";
+      # Chrome and Chromium share a CPE
+      product = "chrome";
+      version = base.version;
+      update = "*";
+    };
   };
 })
