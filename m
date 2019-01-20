From: "Scott W. Dunlop" <swdunlop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kak-lsp: init at 6.0.1
Date: Sun, 20 Jan 2019 00:41:17 +0000
Message-ID: <54348.patch.47f64b53b5d8@nixpkgs.nixlore.dev>
In-Reply-To: <54348@nixpkgs.nixlore.dev>
References: <54348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54348/commits/47f64b53b5d8aebc7590df79a1a0152436c927e0
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kak-lsp/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/kak-lsp/default.nix

diff --git a/pkgs/tools/misc/kak-lsp/default.nix b/pkgs/tools/misc/kak-lsp/default.nix
new file mode 100644
index 000000000000..6b59b33a4a9f
--- /dev/null
+++ b/pkgs/tools/misc/kak-lsp/default.nix
@@ -0,0 +1,29 @@
+# references: 
+# - https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=kak-lsp-git
+{ stdenv, fetchFromGitHub, rustPlatform, }:
+rustPlatform.buildRustPackage rec {
+  name = "kak-lsp-${version}";
+  version = "6.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ul";
+    repo = "kak-lsp";
+    rev = "v${version}";
+    sha256 = "0jn5ajs4sfa47gy585l8rj9yfy3qvxkzrbjb737gwc4ac4l1v9zn";
+  };
+
+  cargoSha256 = "19mmfylskkb06mzvnz97wrhh8ni8knawyl0m47fysd661fhsr7r0";
+
+  preFixup = ''
+    mkdir -p "$out/share/kak-lsp/examples"
+    cp kak-lsp.toml "$out/share/kak-lsp/examples/"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Kakoune Language Server Protocol Client";
+    homepage = https://github.com/ul/kak-lsp;
+    license = with licenses; [ unlicense ];
+    maintainers = [ maintainers.swdunlop ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c43ae2f354e..f466ca75a2ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3651,6 +3651,8 @@ in
   kalibrate-hackrf = callPackage ../tools/misc/kalibrate-hackrf { };
 
   kakoune = callPackage ../applications/editors/kakoune { };
+  
+  kak-lsp = callPackage ../tools/misc/kak-lsp { };
 
   kbdd = callPackage ../applications/window-managers/kbdd { };
 
