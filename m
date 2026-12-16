From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hiddify-app: nixfmt
Date: Wed, 16 Dec 2026 12:22:45 +0000
Message-ID: <603179.patch.0b6c1a801ca4@nixpkgs.nixlore.dev>
In-Reply-To: <603179@nixpkgs.nixlore.dev>
References: <603179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603179/commits/0b6c1a801ca4eb3e2de94b653906b87d048afd33
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index e9583b280286..dc94ecfd86b8 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -12,12 +12,13 @@ appimageTools.wrapType2 (finalAttrs: {
     hash = "sha256-B+ZWXoR5pnicpkVpJKkc6IbnFn+Dhk8LogvDKOm25Ms=";
   };
 
-  extraPkgs = p: with p; [
-    libepoxy
-    libayatana-appindicator
-    curl
-    zstd
-  ];
+  extraPkgs =
+    p: with p; [
+      libepoxy
+      libayatana-appindicator
+      curl
+      zstd
+    ];
 
   extraInstallCommands = ''
     install -Dm644 ${finalAttrs.contents}/hiddify.desktop $out/share/applications/hiddify-app.desktop
