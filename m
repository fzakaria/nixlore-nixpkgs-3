From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashtop: init at 0.8.23
Date: Sun, 03 May 2020 20:25:21 +0000
Message-ID: <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
In-Reply-To: <86673@nixpkgs.nixlore.dev>
References: <86673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86673/commits/ddaa1ccaa421bdd3022537060fa1ef8a4be56058
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixups:
- bashtop: use procps instead of procps-ng alias

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 pkgs/tools/system/bashtop/default.nix | 35 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/system/bashtop/default.nix

diff --git a/pkgs/tools/system/bashtop/default.nix b/pkgs/tools/system/bashtop/default.nix
new file mode 100644
index 000000000000..5d56c86ce87e
--- /dev/null
+++ b/pkgs/tools/system/bashtop/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, fetchFromGitHub
+, bash_5
+, curl
+, lm_sensors
+, procps
+, sysstat
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bashtop";
+  version = "0.8.23";
+
+  src = fetchFromGitHub {
+    owner = "aristocratos";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0y6yxm2vmbz0373cfdl6mjh8vhs0r0wcng82n304klx90qxg3ljp";
+  };
+
+  buildInputs = [ bash_5 curl lm_sensors procps sysstat ];
+
+  dontBuild = true;
+  installPhase = ''
+    install -Dm755 ${pname} $out/bin/${pname}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Linux resource monitor";
+    homepage = "https://github.com/aristocratos/bashtop";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 954b8eb60c7b..a57bfbad0911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2301,6 +2301,8 @@ in
 
   bareos = callPackage ../tools/backup/bareos { };
 
+  bashtop = callPackage ../tools/system/bashtop { };
+
   bats = callPackage ../development/interpreters/bats { };
 
   bbe = callPackage ../tools/misc/bbe { };
