From: "Daniel Duan" <daniel@duan.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tre: init at 0.2.2
Date: Sun, 03 Nov 2019 07:37:04 +0000
Message-ID: <72675.patch.b600954a8e9d@nixpkgs.nixlore.dev>
In-Reply-To: <72675@nixpkgs.nixlore.dev>
References: <72675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72675/commits/b600954a8e9d7ef6b5f0a35fe8d056d5143689bb
X-GitHub-Login: dduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tre is a improved version of the command `tree`. It's main additions:

1. colored output
2. ignores paths specified in .gitignore
3. editor alias for each entity listed

Source/Homepage: https://github.com/dduan/tre
---
 maintainers/maintainer-list.nix   |  6 ++++++
 pkgs/tools/system/tre/default.nix | 24 ++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/system/tre/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 854b033f0564..eedab91e4518 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1563,6 +1563,12 @@
     githubId = 14032;
     name = "Daniel Brockman";
   };
+  dduan = {
+    email = "daniel@duan.ca";
+    github = "dduan";
+    githubId = 75067;
+    name = "Daniel Duan"
+  };
   deepfire = {
     email = "_deepfire@feelingofgreen.ru";
     github = "deepfire";
diff --git a/pkgs/tools/system/tre/default.nix b/pkgs/tools/system/tre/default.nix
new file mode 100644
index 000000000000..3d700051288e
--- /dev/null
+++ b/pkgs/tools/system/tre/default.nix
@@ -0,0 +1,24 @@
+with import <nixpkgs> {};
+
+rustPlatform.buildRustPackage rec {
+  name = "tre-${version}";
+  version = "v0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "dduan";
+    repo = "tre";
+    rev = "${version}";
+    sha256 = "1fazw2wn738iknbv54gv7qll7d4q2gy9bq1s3f3cv21cdv6bqral";
+  };
+
+  cargoSha256 = "1lf7g96jh7apw537a0sm3a1ivf36bbxqbzllldjkbrh0x0fb4wpb";
+  verifyCargoDeps = true;
+
+  meta = with stdenv.lib; {
+    description = "Tree command, improved";
+    homepage = https://github.com/dduan/tre;
+    license = licenses.mit;
+    maintainers = [ maintainers.dduan ];
+    platforms = platforms.all;
+  };
+}
