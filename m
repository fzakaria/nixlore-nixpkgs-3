From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clojure: build clojure-tools from source
Date: Fri, 15 Dec 2017 02:30:51 +0000
Message-ID: <32695.patch.56a33199e5e5@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695/commits/56a33199e5e57b3adb15b33f0afc653f2ce13b8a
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/clojure/default.nix          | 65 ++++++++-----------
 1 file changed, 28 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
index 5aaa18e5ac68..b5b7a09bf1ab 100644
--- a/pkgs/development/interpreters/clojure/default.nix
+++ b/pkgs/development/interpreters/clojure/default.nix
@@ -1,51 +1,42 @@
-{ stdenv, fetchurl, jdk, makeWrapper }:
+{ stdenv, fetchFromGitHub, fetchMaven, maven }:
 
-let version = "1.9.0.273"; in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "clojure-${version}";
+  version = "1.9.0.273";
+
+  src = fetchFromGitHub {
+    owner = "clojure";
+    repo = "brew-install";
+    rev = version;
+    sha256 = "06cfr2jjwvqml19na5220dgyjy4dhkv27l0b2ck02fy5a796vh84";
+  };
 
-  src = fetchurl {
-    url = "https://download.clojure.org/install/clojure-tools-${version}.tar.gz";
-    sha256 = "0xmrq3xvr002jgq8m1j0y5ld0rcr49608g3gqxgyxzjqswacglb4";
+  deps = fetchMaven {
+    inherit src;
+    sha256 = "0h80p8jl9w59hc0xrr6lswznh2hi8bjj8h99p2jpjnqfcwdyxrnd";
   };
 
-  buildInputs = [ jdk makeWrapper ];
+  nativeBuildInputs = [ maven ];
+
+  buildPhase = "mvn -o -Dmaven.repo.local=${deps} package";
 
   installPhase = ''
-    pwd
-    ls -la
-    mkdir -p $out/libexec $out/bin
-    cp -f deps.edn example-deps.edn $out
-    cp -f clojure-tools-${version}.jar $out/libexec
-    sed -i -e "s@PREFIX@$out@g" clojure
-    cp -f clj clojure $out/bin
+    local prefix=$out/share/clojure
+    local source=target/classes
+
+    substituteInPlace $source/clojure --replace PREFIX $prefix
+    install -Dt $out/bin $source/{clj,clojure}
+
+    mkdir -p $prefix $prefix/libexec
+    cp target/clojure-tools-${version}.jar $prefix/libexec
+    cp $source/{,example-}deps.edn $prefix
   '';
 
   meta = with stdenv.lib; {
-    description = "A Lisp dialect for the JVM";
-    homepage = https://clojure.org/;
+    description = "The Clojure programming language";
+    homepage = https://clojure.org;
     license = licenses.epl10;
-    longDescription = ''
-      Clojure is a dynamic programming language that targets the Java
-      Virtual Machine. It is designed to be a general-purpose language,
-      combining the approachability and interactive development of a
-      scripting language with an efficient and robust infrastructure for
-      multithreaded programming. Clojure is a compiled language - it
-      compiles directly to JVM bytecode, yet remains completely
-      dynamic. Every feature supported by Clojure is supported at
-      runtime. Clojure provides easy access to the Java frameworks, with
-      optional type hints and type inference, to ensure that calls to Java
-      can avoid reflection.
-
-      Clojure is a dialect of Lisp, and shares with Lisp the code-as-data
-      philosophy and a powerful macro system. Clojure is predominantly a
-      functional programming language, and features a rich set of immutable,
-      persistent data structures. When mutable state is needed, Clojure
-      offers a software transactional memory system and reactive Agent
-      system that ensure clean, correct, multithreaded designs.
-    '';
-    maintainers = with maintainers; [ the-kenny ];
+    maintainers = with maintainers; [ the-kenny yegortimoshenko ];
     platforms = platforms.unix;
   };
 }
