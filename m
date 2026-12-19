From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opnplug: migrate override wrapper to by-name
Date: Sat, 19 Dec 2026 16:08:05 +0000
Message-ID: <604716.patch.f0b5a18e865f@nixpkgs.nixlore.dev>
In-Reply-To: <604716@nixpkgs.nixlore.dev>
References: <604716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604716/commits/f0b5a18e865fa1af16f6bef0601ed0f61a610564
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opnplug/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/op/opnplug/package.nix

diff --git a/pkgs/by-name/op/opnplug/package.nix b/pkgs/by-name/op/opnplug/package.nix
new file mode 100644
index 000000000000..9dc24a40f394
--- /dev/null
+++ b/pkgs/by-name/op/opnplug/package.nix
@@ -0,0 +1,7 @@
+{
+  adlplug,
+}:
+
+adlplug.override {
+  type = "OPN";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..7bc078dc4f55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -948,8 +948,6 @@ with pkgs;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
 
-  opnplug = adlplug.override { type = "OPN"; };
-
   aflplusplus = callPackage ../tools/security/aflplusplus { wine = null; };
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
