From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.noods: init at 0-unstable-2026-06-28
Date: Tue, 29 Dec 2026 13:56:14 +0000
Message-ID: <608939.patch.1d5f3eee4832@nixpkgs.nixlore.dev>
In-Reply-To: <608939@nixpkgs.nixlore.dev>
References: <608939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608939/commits/1d5f3eee48322d3da1aaa2251c3964b64eff7f07
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/noods.nix       | 24 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/noods.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/noods.nix b/pkgs/by-name/li/libretroPackages/cores/noods.nix
new file mode 100644
index 000000000000..da9e60460448
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/noods.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "noods";
+  version = "0-unstable-2026-06-28";
+
+  src = fetchFromGitHub {
+    owner = "jonian";
+    repo = "libretro-noods";
+    rev = "9a2665306927ede64f4b5c109df79f4015607dbc";
+    hash = "sha256-hr5nicSSzApmkgEjtyfn9DPtKrez/nVDiRv2VfMzzPM=";
+  };
+
+  makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 finalAttrs.src.rev}" ];
+
+  meta = {
+    description = "Port of NooDS to libretro";
+    homepage = "https://github.com/jonian/libretro-noods";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index d030862e2ed5..351d2e08e986 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -148,6 +148,8 @@ lib.makeScope newScope (self: {
 
   nestopia = self.callPackage ./cores/nestopia.nix { };
 
+  noods = self.callPackage ./cores/noods.nix { };
+
   np2kai = self.callPackage ./cores/np2kai.nix { };
 
   nxengine = self.callPackage ./cores/nxengine.nix { };
