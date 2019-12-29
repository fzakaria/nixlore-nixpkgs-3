From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sman: init at 0.2.0
Date: Sun, 29 Dec 2019 23:37:04 +0000
Message-ID: <76668.patch.3895233660e5@nixpkgs.nixlore.dev>
In-Reply-To: <76668@nixpkgs.nixlore.dev>
References: <76668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76668/commits/3895233660e535e905dd5552d2873808785b8edf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sman/default.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/sman/default.nix

diff --git a/pkgs/tools/misc/sman/default.nix b/pkgs/tools/misc/sman/default.nix
new file mode 100644
index 000000000000..9ef8e0e29f0d
--- /dev/null
+++ b/pkgs/tools/misc/sman/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, fetchFromGitHub
+, ncurses
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sman";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jtojnar";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1b06x4xxbr1dz5plw00b5r8pcz8rbc23w3nw1zhhng53ssyr8y6y";
+  };
+
+  cargoSha256 = "0j1wnvddbj1mfxzmfzw2fzcgs3di1zq8xy7ap7742dnhkhkczdhv";
+
+  buildInputs = [
+    ncurses
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Utility for selecting manpage section to be opened";
+    homepage = "https://github.com/jtojnar/sman";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b5f0e03004f..8f2763ac215d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4882,6 +4882,8 @@ in
 
   man-db = callPackage ../tools/misc/man-db { };
 
+  sman = callPackage ../tools/misc/sman { };
+
   mandoc = callPackage ../tools/misc/mandoc { };
 
   mawk = callPackage ../tools/text/mawk { };
