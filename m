From: "Drill Bear" <vklquevs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile: Populate LD_LIBRARY_PATH to load shared libraries
Date: Wed, 12 Oct 2016 18:10:22 +0000
Message-ID: <19493.patch.acaead103b08@nixpkgs.nixlore.dev>
In-Reply-To: <19493@nixpkgs.nixlore.dev>
References: <19493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19493/commits/acaead103b089063c1231c2ebb15ce7adbed8138
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/setup-hook-2.0.sh | 4 ++++
 pkgs/development/interpreters/guile/setup-hook.sh     | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/guile/setup-hook-2.0.sh b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
index fd1dc944ed44..25cf23c7b4ef 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.0.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
@@ -8,6 +8,10 @@ addGuileLibPath () {
         export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
         export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
     fi
+    if test -d "$1/lib"
+    then
+        export LD_LIBRARY_PATH="${LD_LIBRARY_PATH}${LD_LIBRARY_PATH:+:}$1/lib"
+    fi
 }
 
 envHooks+=(addGuileLibPath)
diff --git a/pkgs/development/interpreters/guile/setup-hook.sh b/pkgs/development/interpreters/guile/setup-hook.sh
index c1d19e579ed5..cae5c8e38777 100644
--- a/pkgs/development/interpreters/guile/setup-hook.sh
+++ b/pkgs/development/interpreters/guile/setup-hook.sh
@@ -3,6 +3,10 @@ addGuileLibPath () {
     then
         export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
     fi
+    if test -d "$1/lib"
+    then
+        export LD_LIBRARY_PATH="${LD_LIBRARY_PATH}${LD_LIBRARY_PATH:+:}$1/lib"
+    fi
 }
 
 envHooks+=(addGuileLibPath)
