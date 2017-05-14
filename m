From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] diary: init at 0.3
Date: Sun, 14 May 2017 16:06:38 +0000
Message-ID: <25783.patch.4efafe6ffdb4@nixpkgs.nixlore.dev>
In-Reply-To: <25783@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783/commits/4efafe6ffdb4362bd0bbe3c2cd62519b36f0091d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diary/default.nix | 29 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/diary/default.nix

diff --git a/pkgs/applications/misc/diary/default.nix b/pkgs/applications/misc/diary/default.nix
new file mode 100644
index 000000000000..da8e66eb2b9e
--- /dev/null
+++ b/pkgs/applications/misc/diary/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, ncurses, readline }:
+
+stdenv.mkDerivation rec {
+  version = "0.3";
+  name = "diary-${version}";
+
+  src = fetchFromGitHub {
+    owner = "in0rdr";
+    repo = "diary";
+    rev = "v${version}";
+    sha256 = "0sda8hrnhs7zvl10iri6srllcimi719yvzn22g9jmiryi9sllay6";
+  };
+
+  buildInputs = [ ncurses readline ];
+
+  installPhase = ''
+    mkdir $out/bin -p
+    mkdir $out/share/man/ -p
+    PREFIX=$out make install
+  '';
+
+  meta = {
+    homepage = "https://github.com/in0rdr/diary";
+    description = "Simple CLI diary";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5177932fda6..0099142d2386 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -94,6 +94,8 @@ with pkgs;
 
   cmark = callPackage ../development/libraries/cmark { };
 
+  diary = callPackage ../applications/misc/diary { };
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit (haskellPackages) dhall-nix;
   };
