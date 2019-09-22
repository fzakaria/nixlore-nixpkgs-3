From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lefthook: init at 0.6.3
Date: Sun, 22 Sep 2019 01:09:34 +0000
Message-ID: <69233.patch.26284924fd64@nixpkgs.nixlore.dev>
In-Reply-To: <69233@nixpkgs.nixlore.dev>
References: <69233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69233/commits/26284924fd644f6d895e56c3b8ebdb588514a6d8
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-control/lefthook/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/version-control/lefthook/default.nix

diff --git a/pkgs/development/tools/version-control/lefthook/default.nix b/pkgs/development/tools/version-control/lefthook/default.nix
new file mode 100644
index 000000000000..6a1063d9288c
--- /dev/null
+++ b/pkgs/development/tools/version-control/lefthook/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "lefthook";
+  version = "0.6.3";
+
+  goPackagePath = "github.com/Arkweid/lefthook";
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "Arkweid";
+    repo = "lefthook";
+    sha256 = "01zvlw2yyxjg92d1qag1b42kc2kd68h4fmrv9y6ar7z0rw3p9a5d";
+  };
+
+  modSha256 = "0mjhw778x40c2plmjlkiry4rwvr9xkz65b88a61j86liv2plbmq2";
+
+  meta = with stdenv.lib; {
+    description = "Fast and powerful Git hooks manager for any type of projects.";
+    homepage = https://evilmartians.com/chronicles/lefthook-knock-your-teams-code-back-into-shape?utm_source=lefthook;
+    license = licenses.mit;
+    maintainers = with maintainers; [ rencire ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 830b1505370f..292025cb91b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10227,6 +10227,9 @@ in
 
   nsis = callPackage ../development/tools/nsis { };
 
+  ### DEVELOPMENT / TOOLS / VERSION CONTROL
+  lefthook = callPackage ../development/tools/version-control/lefthook {};
+
   ### DEVELOPMENT / LIBRARIES
 
   a52dec = callPackage ../development/libraries/a52dec { };
