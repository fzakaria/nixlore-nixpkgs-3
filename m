From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] translate-toolkit: Init at 2.2.5
Date: Wed, 11 Oct 2017 05:35:33 +0000
Message-ID: <30307.patch.f001937efa51@nixpkgs.nixlore.dev>
In-Reply-To: <30307@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307/commits/f001937efa51eb2990b9a68bac4da47a85ab8881
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |  2 ++
 pkgs/top-level/python-packages.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c6d4ad356e4..646731e55217 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4738,6 +4738,8 @@ with pkgs;
 
   translate-shell = callPackage ../applications/misc/translate-shell { };
 
+  translate-toolkit = python3Packages.translate-toolkit;
+
   trash-cli = callPackage ../tools/misc/trash-cli { };
 
   trickle = callPackage ../tools/networking/trickle {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d33b7fd6dd53..03ac19ec012e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20710,6 +20710,36 @@ in {
 
   transaction = callPackage ../development/python-modules/transaction { };
 
+  translate-toolkit = buildPythonPackage rec {
+    name = "translate-toolkit-${version}";
+    version = "2.2.5";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "translate";
+      repo = "translate";
+      rev = version;
+      sha256 = "05mh5h92w4h4899javn6grf5plbc9s6s968l7b77s912v8rsjy1r";
+    };
+
+    propagatedBuildInputs = with self; [
+      six diff-match-patch lxml python-Levenshtein chardet pycountry
+    ];
+    checkInputs = with self; [ pytest ];
+
+    # test_xliff_conformance requires network
+    checkPhase = ''
+      py.test -k 'not test_xliff_conformance' tests
+    '';
+
+    meta = {
+      description = "Useful localization tools for building localization & translation systems";
+      homepage = http://toolkit.translatehouse.org/;
+      license = stdenv.lib.licenses.gpl2;
+      maintainers = with stdenv.lib.maintainers; [ phile314 ];
+      platforms = with stdenv.lib.platforms; unix;
+    };
+  };
+
 
   transmissionrpc = buildPythonPackage rec {
     name = "transmissionrpc-${version}";
