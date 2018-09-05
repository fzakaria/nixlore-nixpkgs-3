From: "stites" <sam@stites.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettyping: init at 1.0.1
Date: Wed, 05 Sep 2018 18:48:25 +0000
Message-ID: <46116.patch.883dcdec4c7c@nixpkgs.nixlore.dev>
In-Reply-To: <46116@nixpkgs.nixlore.dev>
References: <46116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46116/commits/883dcdec4c7ccbc9f9dee23126439feb4d91c133
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 pkgs/development/tools/prettyping/default.nix | 32 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/prettyping/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6356c0c7cefe..6585203ca216 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3888,6 +3888,11 @@
     github = "StillerHarpo";
     name = "Florian Engel";
   };
+  stites = {
+    email = "sam@stites.io";
+    github = "stites";
+    name = "Sam Stites";
+  };
   stumoss = {
     email = "samoss@gmail.com";
     github = "stumoss";
diff --git a/pkgs/development/tools/prettyping/default.nix b/pkgs/development/tools/prettyping/default.nix
new file mode 100644
index 000000000000..ab323ec4cfc9
--- /dev/null
+++ b/pkgs/development/tools/prettyping/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit }:
+
+stdenv.mkDerivation rec {
+  name = "prettyping-${version}";
+  version = "1.0.1";
+
+  src = fetchgit {
+    url = "https://github.com/denilsonsa/prettyping";
+    rev = "e8d7538b8742b27cffe28e9dfe13d1d1a12288e3";
+    sha256 = "05vfaq9y52z40245j47yjk1xaiwrazv15sgjq64w91dfyahjffxf";
+    fetchSubmodules = false;
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    chmod +x $src/prettyping
+    install $src/prettyping $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A wrapper around the standard ping tool, making the output prettier, more colorful, more compact, and easier to read.";
+    longDescription = ''
+      `prettyping` runs the standard ping in background and parses its output, showing ping responses in a graphical way at the terminal (by using colors and Unicode characters). Don’t have support for UTF-8 in your terminal? No problem, you can disable it and use standard ASCII characters instead. Don’t have support for colors? No problem, you can also disable them.
+    '';
+    homepage = http://denilson.sa.nom.br/prettyping/;
+    license = licenses.mit;
+    maintainers = [ maintainers.stites ];
+    platforms = platforms.all;
+  };
+}
+
+
