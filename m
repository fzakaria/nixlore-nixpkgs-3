From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writefreely: init at 0.10.0
Date: Wed, 10 Jul 2019 10:47:09 +0000
Message-ID: <64564.patch.c973b1c53e03@nixpkgs.nixlore.dev>
In-Reply-To: <64564@nixpkgs.nixlore.dev>
References: <64564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64564/commits/c973b1c53e030d9766d1fd660a37dfa8d019ce2a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../networking/writefreely/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/networking/writefreely/default.nix

diff --git a/pkgs/applications/networking/writefreely/default.nix b/pkgs/applications/networking/writefreely/default.nix
new file mode 100644
index 000000000000..1def61f078ff
--- /dev/null
+++ b/pkgs/applications/networking/writefreely/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  name = "writefreely-${version}";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "writeas";
+    repo = "writefreely";
+    rev = "v${version}";
+    sha256 = "1nnxba549nqcv9pmldkf42yggipxrwbx914anrh4wx5c128yjgbs";
+  };
+
+  modSha256 = "0n95awrf2a63z3qf3y2y7snmw0pfgzn6aliqdp6y03r7ipdqs9ij";
+
+  meta = with lib; {
+    description = "A simple, federated blogging platform";
+    homepage = https://writefreely.org;
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3943d02499cf..a4984f645f61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24046,6 +24046,8 @@ in
 
   wraith = callPackage ../applications/networking/irc/wraith { };
 
+  writefreely = callPackage ../applications/networking/writefreely { };
+
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
 
   wxsqlite3 = callPackage ../development/libraries/wxsqlite3 {
