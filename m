From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ls4: init at 1.0
Date: Wed, 31 Jul 2019 02:19:03 +0000
Message-ID: <65619.patch.02000395690a@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/02000395690aba9413c7aa85281543edf738b611
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/ls4/default.nix             | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/science/logic/ls4/default.nix

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
new file mode 100644
index 000000000000..0c41884ef343
--- /dev/null
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -0,0 +1,38 @@
+{ zlib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "ls4-${version}";
+
+  version = "1.0";
+
+  buildInputs = [ zlib ];
+
+  buildPhase = ''
+  cd core
+  # These object files were committed into the git repo, perhaps accidentally
+  rm -f aiger.o
+  rm -f aiger.o_32
+  gcc -g -O3 -c aiger.c
+  make
+  '';
+
+  installPhase = ''
+  mkdir -p $out/bin
+  cp ls4 $out/bin
+  '';
+
+  src = fetchFromGitHub {
+    owner = "quickbeam123";
+    repo = "ls4";
+    rev = "0293895817ede193277b321a38226abdfdf75bef";
+    sha256 = "11j34qia9pb9jqfqggzpypi7y6bq7pdhx9pvl845n9cysc8zsdfj";
+  };
+
+  meta = with stdenv.lib; {
+    description = "A solver for temporal logic, in particular a PLTL-prover based on labelled superposition with partial model guidance. Based off of minisat.";
+    homepage = "https://github.com/quickbeam123/ls4";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [changlinli];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81fae113b0a9..3e74c39358f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23238,6 +23238,8 @@ in
 
   logisim = callPackage ../applications/science/logic/logisim {};
 
+  ls4 = callPackage ../applications/science/logic/ls4 {};
+
   ltl2ba = callPackage ../applications/science/logic/ltl2ba {};
 
   metis-prover = callPackage ../applications/science/logic/metis-prover { };
