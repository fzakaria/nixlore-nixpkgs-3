From: "Timothy DeHerrera" <34083928+nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kakoune-lsp-client: init 5.2.1
Date: Wed, 05 Sep 2018 20:47:37 +0000
Message-ID: <46121.patch.ac2a43dab089@nixpkgs.nixlore.dev>
In-Reply-To: <46121@nixpkgs.nixlore.dev>
References: <46121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46121/commits/ac2a43dab089ca770d0e204ee2e07c2ddd87a5a2
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../tools/misc/kakoune-lsp-client/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/misc/kakoune-lsp-client/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6356c0c7cefe..3f791c2cb20a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2947,6 +2947,11 @@
     github = "np";
     name = "Nicolas Pouillard";
   };
+  nrdxp = {
+    email = "34083928+nrdxp@users.noreply.github.com";
+    github = "nrdxp";
+    name = "Timothy DeHerrera";
+  };
   nslqqq = {
     email = "nslqqq@gmail.com";
     name = "Nikita Mikhailov";
diff --git a/pkgs/development/tools/misc/kakoune-lsp-client/default.nix b/pkgs/development/tools/misc/kakoune-lsp-client/default.nix
new file mode 100644
index 000000000000..2a6d4af56c32
--- /dev/null
+++ b/pkgs/development/tools/misc/kakoune-lsp-client/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  name = "kakoune-lsp-client-${version}";
+  version = "5.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ul";
+    repo = "kak-lsp";
+    rev = "v" + version;
+    sha256 = "0jgdpxcjvzk6zp3kak6bhvhzmgmaga74ia1c3y2i5z39w6gjbycj";
+  };
+
+  cargoSha256 = "0pa16923n2nkxxz991dgh9ilydpi4lfb9j23aciylmss909dv29f";
+
+  postInstall = ''
+    install -Dm644 -t "$out/etc/kak-lsp" kak-lsp.toml
+    install -Dm644 -t "$out/lib/systemd/user" kak-lsp.service
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Language Server Protocol client for Kakoune implemented in Rust";
+    homepage = https://github.com/ul/kak-lsp;
+    license = with licenses; [ unlicense ];
+    maintainers = with maintainers; [ nrdxp ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3cb6069caf8..69acfe67d7c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3438,6 +3438,8 @@ with pkgs;
 
   kakoune = callPackage ../applications/editors/kakoune { };
 
+  kakoune-lsp-client = callPackage ../development/tools/misc/kakoune-lsp-client { };
+
   kbdd = callPackage ../applications/window-managers/kbdd { };
 
   kdbplus = pkgsi686Linux.callPackage ../applications/misc/kdbplus { };
