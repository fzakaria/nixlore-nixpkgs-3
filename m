From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] clarissa: init at 1.0-80-g00c2581
Date: Fri, 27 Sep 2019 15:48:22 +0000
Message-ID: <69660.patch.ecf448c64b7b@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660/commits/ecf448c64b7bfa150b46ef698bf7c692c01a55fc
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/clarissa/default.nix | 46 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/networking/clarissa/default.nix

diff --git a/pkgs/tools/networking/clarissa/default.nix b/pkgs/tools/networking/clarissa/default.nix
new file mode 100644
index 000000000000..0ac0f624e680
--- /dev/null
+++ b/pkgs/tools/networking/clarissa/default.nix
@@ -0,0 +1,46 @@
+{ lib, stdenv
+, fetchFromGitLab
+, libpcap, perl
+, asciidoctor
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "clarissa";
+  version = "1.0-80-g00c2581";
+
+  outputs = [ "out" "man" ];
+  separateDebugInfo = true;
+
+  src = fetchFromGitLab {
+    owner = "evils";
+    repo = "clarissa";
+    rev = "00c258184642f62d7ce151bcf7ce5e13e72ce681";
+    hash = "sha256-YQzsZ9rooCTUaGG7GVAmN0aTmNHzPHARHWhwXSgWUHU=";
+  };
+
+  nativeBuildInputs = [ asciidoctor ];
+  buildInputs = [ libpcap ];
+
+  installTargets = "install-clarissa";
+
+  checkInputs = [ perl ];
+  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
+
+  checkTarget = "test";
+  doCheck = true;
+
+  dontBuild = true;
+
+  meta = with lib; {
+    description = "Near-real-time network census daemon";
+    longDescription = ''
+      Clarissa is a daemon which keeps track of connected MAC addresses on a network.
+      It can report these with sub-second resolution and can monitor passively.
+    '';
+    homepage = "https://gitlab.com/evils/clarissa";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.evils ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d61c44a95e..83577e9c1d99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1853,6 +1853,8 @@ with pkgs;
     withDriver = false;
   };
 
+  clarissa = callPackage ../tools/networking/clarissa { };
+
   fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
 
   coconut = with python3Packages; toPythonApplication coconut;
