From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] guile-ssh: init at 0.12.0
Date: Sun, 09 Feb 2020 19:40:03 +0000
Message-ID: <79650.patch.064bb8a4bfae@nixpkgs.nixlore.dev>
In-Reply-To: <79650@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650/commits/064bb8a4bfae482da50c155e6238c37a3ba2fbf6
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-ssh/default.nix       | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-ssh/default.nix

diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
new file mode 100644
index 000000000000..de05fecdb1b8
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-ssh/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkgconfig, which, texinfo, guile, libssh }:
+stdenv.mkDerivation rec {
+  pname = "guile-ssh";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "artyom-poptsov";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "054hd9rzfhb48gc1hw3rphhp0cnnd4bs5qmidy5ygsyvy9ravlad";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig which texinfo ];  # Which is probably a hack
+  buildInputs = [ guile libssh ]; # Maybe use libssh2
+
+  meta = with stdenv.lib; {
+    description = "Provides access to the SSH protocol for GNU Guile";
+    homepage = "https://github.com/artyom-poptsov/guile-ssh";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ johnazoidberg ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f83ffc7197e6..55600e6cc16b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9574,6 +9574,8 @@ in
 
   guile-sqlite3 = callPackage ../development/guile-modules/guile-sqlite3 { };
 
+  guile-ssh = callPackage ../development/guile-modules/guile-ssh { };
+
   guile-xcb = callPackage ../development/guile-modules/guile-xcb {
     guile = guile_2_0;
   };
