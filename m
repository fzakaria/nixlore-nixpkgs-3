From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feishin-web: migrate override wrapper to by-name
Date: Fri, 18 Dec 2026 15:12:22 +0000
Message-ID: <604249.patch.80bd5fc2b4eb@nixpkgs.nixlore.dev>
In-Reply-To: <604249@nixpkgs.nixlore.dev>
References: <604249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604249/commits/80bd5fc2b4eb1c87531c512696eaff256d974610
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishin-web/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix         | 1 -
 2 files changed, 7 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fe/feishin-web/package.nix

diff --git a/pkgs/by-name/fe/feishin-web/package.nix b/pkgs/by-name/fe/feishin-web/package.nix
new file mode 100644
index 000000000000..032aa26874bc
--- /dev/null
+++ b/pkgs/by-name/fe/feishin-web/package.nix
@@ -0,0 +1,7 @@
+{
+  feishin,
+}:
+
+feishin.override {
+  webVersion = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56cc3d0ee3fb..399c3cb87b32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9817,5 +9817,4 @@ with pkgs;
     enableX11 = true;
   };
 
-  feishin-web = feishin.override { webVersion = true; };
 }
