From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] A sample coreutils --version test
Date: Mon, 12 Mar 2018 02:06:09 +0000
Message-ID: <36842.patch.0f113c2391ab@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/0f113c2391aba2bb69bf7b2c699e58ffba20bbcd
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/default.nix     |  4 ++++
 tests/lib/default.nix | 13 +++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/tests/default.nix b/tests/default.nix
index 9f928bea5491..73eef49e5de2 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -7,4 +7,8 @@ rec {
   maxima = callTest ./maxima.nix {};
   libreoffice = callTest ./libreoffice.nix {};
   pdf = callTest ./latex-zathura.nix {};
+
+  coreutils-versions = test-lib.checkAllExecutables pkgs.coreutils {
+    skipRegex = "(false|test)";
+  };
 }
diff --git a/tests/lib/default.nix b/tests/lib/default.nix
index 940c1838c695..9acbfbc5ab62 100644
--- a/tests/lib/default.nix
+++ b/tests/lib/default.nix
@@ -46,4 +46,17 @@ rec {
     "${lib.getBin pkgs.fmbt}/bin/fmbt-python" \
       -c ${lib.escapeShellArg fmbtHeader}${lib.escapeShellArg code}
   '';
+
+  checkAllExecutables = package: {
+    flags ? "--version", regexp ? ".", skipRegex ? "^$"
+  }: 
+  runCommand "${package.name}-executable-check" {} ''
+    mkdir "$out"
+    for i in "${package}"/bin/*; do
+      if echo "$i" | grep -Ev ${lib.escapeShellArg skipRegex}; then
+        "$i" ${flags} | grep -E ${lib.escapeShellArg regexp} |
+          tee "$out/$(basename "$i")"
+      fi
+    done
+  '';
 }
