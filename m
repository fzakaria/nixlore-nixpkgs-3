From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] guile-ssh: init at 0.12.0
Date: Fri, 17 Apr 2020 21:30:46 +0000
Message-ID: <85463.patch.d54afe5fe7b5@nixpkgs.nixlore.dev>
In-Reply-To: <85463@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463/commits/d54afe5fe7b550a8b10842c1952a63839b77878e
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-ssh/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-ssh/default.nix

diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
new file mode 100644
index 000000000000..f0902c1bcab2
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-ssh/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, guile, libssh
+, autoreconfHook, pkg-config, texinfo, which
+}:
+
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
+  configureFlags = [ "--with-guilesitedir=\${out}/share/guile/site" ];
+
+  postFixup = ''
+    for f in $out/share/guile/site/ssh/**.scm; do \
+      substituteInPlace $f \
+        --replace "libguile-ssh" "$out/lib/libguile-ssh"; \
+    done
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkg-config texinfo which ];
+  buildInputs = [ guile ];
+  propagatedBuildInputs = [ libssh ];
+
+  meta = with stdenv.lib; {
+    description = "Bindings to Libssh for GNU Guile";
+    homepage = "https://github.com/artyom-poptsov/guile-ssh";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bqv ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ce26b5f1009..5ddff250a598 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9723,6 +9723,8 @@ in
 
   guile-sqlite3 = callPackage ../development/guile-modules/guile-sqlite3 { };
 
+  guile-ssh = callPackage ../development/guile-modules/guile-ssh { };
+
   guile-xcb = callPackage ../development/guile-modules/guile-xcb {
     guile = guile_2_0;
   };
