From: "Daniel Akhterov" <akhterovd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add rusty-tags 3.5.1 release
Date: Mon, 03 Jun 2019 01:22:11 +0000
Message-ID: <62557.patch.891960f0b422@nixpkgs.nixlore.dev>
In-Reply-To: <62557@nixpkgs.nixlore.dev>
References: <62557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62557/commits/891960f0b4225d1dd95ca6cf4fe73f82dc0569c1
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../tools/misc/rusty-tags/default.nix         | 24 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/misc/rusty-tags/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9dc8319301c..c3599b389a6e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1153,6 +1153,11 @@
     github = "danharaj";
     name = "Dan Haraj";
   };
+  danielakhterov = {
+    email = "akhterovd@gamil.com";
+    github = "danielakhterov";
+    name = "Daniel Akhterov";
+  };
   danieldk = {
     email = "me@danieldk.eu";
     github = "danieldk";
diff --git a/pkgs/development/tools/misc/rusty-tags/default.nix b/pkgs/development/tools/misc/rusty-tags/default.nix
new file mode 100644
index 000000000000..cb9a74d1b4d7
--- /dev/null
+++ b/pkgs/development/tools/misc/rusty-tags/default.nix
@@ -0,0 +1,24 @@
+/* { lib, rustPlatform, fetchFromGitHub }: */
+with import <nixpkgs> {};
+
+rustPlatform.buildRustPackage rec {
+  name = "rusty-tags-${version}";
+  version = "3.5.1";
+
+  src = fetchFromGitHub {
+    owner = "dan-t";
+    repo = "rusty-tags";
+    rev = "v${version}";
+    sha256 = "1cv3cxjwlbc4rgkp19f8x28igs1xhjz2y05css19sarxbnzbkf34";
+  };
+
+  cargoSha256 = "1llnlr2i1xncwm55c5sg0h6fyv9991xh8iw8acyfgi5a79ylcpb6";
+
+  meta = with lib; {
+    description = "Create ctags/etags for a cargo project and all of its dependencies";
+    homepage = https://github.com/dan-t/rusty-tags;
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ dan-t ];
+    platforms = platforms.all;
+  };
+}
