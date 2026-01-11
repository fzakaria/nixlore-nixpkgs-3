From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] z3: add hello.smt2 installCheck
Date: Sun, 11 Jan 2026 05:17:45 +0000
Message-ID: <478929.patch.593a7ab07a15@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/593a7ab07a15e9e975dd0a16bb939305df977b63
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix      | 2 ++
 pkgs/by-name/z3/z3/tests/hello.smt2 | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/z3/z3/tests/hello.smt2

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 0ac84f36d3ae..94edfc11fa66 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -150,6 +150,8 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
+    [[ "$("$out/bin/z3" ${./tests/hello.smt2})" == $'sat\n1' ]]
+
     ${lib.optionalString pythonBindings ''
       PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
         ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
diff --git a/pkgs/by-name/z3/z3/tests/hello.smt2 b/pkgs/by-name/z3/z3/tests/hello.smt2
new file mode 100644
index 000000000000..4f860aaf3140
--- /dev/null
+++ b/pkgs/by-name/z3/z3/tests/hello.smt2
@@ -0,0 +1,8 @@
+(declare-const x Int)
+
+(assert (> x 0))
+(assert (< x 2))
+
+(check-sat)
+
+(eval x)
