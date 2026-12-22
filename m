From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync-airplay2: move to by-name and exclude from nixpkgs-update
Date: Tue, 22 Dec 2026 19:48:20 +0000
Message-ID: <606094.patch.fbf61774bd7a@nixpkgs.nixlore.dev>
In-Reply-To: <606094@nixpkgs.nixlore.dev>
References: <606094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606094/commits/fbf61774bd7aa62552a9dae7d30477f01dfb471a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shairport-sync-airplay2/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix                     | 4 ----
 2 files changed, 5 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/sh/shairport-sync-airplay2/package.nix

diff --git a/pkgs/by-name/sh/shairport-sync-airplay2/package.nix b/pkgs/by-name/sh/shairport-sync-airplay2/package.nix
new file mode 100644
index 000000000000..8ce1cabb4c02
--- /dev/null
+++ b/pkgs/by-name/sh/shairport-sync-airplay2/package.nix
@@ -0,0 +1,5 @@
+# nixpkgs-update: no auto update
+{ shairport-sync }:
+shairport-sync.override {
+  enableAirplay2 = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf1341463d5c..d86355ce7940 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6832,10 +6832,6 @@ with pkgs;
 
   scalene = with python3Packages; toPythonApplication scalene;
 
-  shairport-sync-airplay2 = shairport-sync.override {
-    enableAirplay2 = true;
-  };
-
   stalwart-webadmin = stalwart_0_15.webadmin;
   stalwart-spam-filter = stalwart_0_15.spam-filter;
 
