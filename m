From: "Alex Ermolov" <aaermolov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-quick-stats: init at 2.0.8
Date: Wed, 05 Jun 2019 13:11:20 +0000
Message-ID: <62730.patch.214aac55b145@nixpkgs.nixlore.dev>
In-Reply-To: <62730@nixpkgs.nixlore.dev>
References: <62730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62730/commits/214aac55b145243b17c79e4f62c071dae05c907d
X-GitHub-Login: wiedzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/default.nix                 |  2 +
 .../git-and-tools/git-quick-stats/default.nix | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 58bd6a35f11d..5cb07889e9e6 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -99,6 +99,8 @@ let
 
   git-open = callPackage ./git-open { };
 
+  git-quick-stats = callPackage ./git-quick-stats { };
+
   git-radar = callPackage ./git-radar { };
 
   git-recent = callPackage ./git-recent {
diff --git a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
new file mode 100644
index 000000000000..e040b34139c3
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, makeWrapper, coreutils, git, gnugrep, gnused }:
+
+stdenv.mkDerivation rec {
+    pname = "git-quick-stats";
+    version = "2.0.8";
+
+    src = fetchFromGitHub {
+        owner = "arzzen";
+        repo = pname;
+        rev = "c11bce17bdb1c7f1272c556605b48770646bf807";
+        sha256 = "1px1sk7b6mjnbclsr1jn33m9k4wd8wqyw4d6w1rgj0ii29lhzmqi";
+    };
+
+    buildInputs = [ makeWrapper ];
+
+    dontBuild = true;
+
+    makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+    wrapperPath = with stdenv.lib; makeBinPath [
+        coreutils
+        git
+        gnugrep
+        gnused
+    ];
+
+    postFixup = ''
+        patchShebangs $out/bin
+
+        wrapProgram $out/bin/git-quick-stats --prefix PATH : "${wrapperPath}"
+    '';
+
+    meta = with stdenv.lib; {
+        description = "Simple and efficient tool to access various statistics in git repository";
+        homepage = "https://github.com/arzzen/git-quick-stats";
+        license = licenses.mit;
+        platforms = platforms.unix;
+    };
+}
