From: "Christine Dodrill" <me@christine.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonplus: init at 0.3.8
Date: Mon, 20 Apr 2020 13:18:04 +0000
Message-ID: <85610.patch.6ef9be401aec@nixpkgs.nixlore.dev>
In-Reply-To: <85610@nixpkgs.nixlore.dev>
References: <85610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85610/commits/6ef9be401aeca7419abf94da87f340cf3f351405
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix

moonplus: use pname
---
 .../compilers/moonplus/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/compilers/moonplus/default.nix

diff --git a/pkgs/development/compilers/moonplus/default.nix b/pkgs/development/compilers/moonplus/default.nix
new file mode 100644
index 000000000000..fa284bfb8724
--- /dev/null
+++ b/pkgs/development/compilers/moonplus/default.nix
@@ -0,0 +1,24 @@
+{ fetchFromGitHub, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "MoonPlus";
+  version = "0.3.8";
+  src = fetchFromGitHub {
+    owner = "pigpigyyy";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "12wcw6zvm1a7hphjngy0hr6ywq1y9wpa9ssrryqv0ni4kamylqqr";
+  };
+
+  installPhase = ''
+    install -D bin/release/moonp $out/bin/moonp
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/pigpigyyy/MoonPlus";
+    description = "Moonscript to Lua compiler";
+    license = licenses.mit;
+    maintainers = with maintainers; [ xe ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4181f6470fe0..7806d7ae4923 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8890,6 +8890,8 @@ in
 
   monoDLLFixer = callPackage ../build-support/mono-dll-fixer { };
 
+  moonplus = callPackage ../development/compilers/moonplus { };
+
   msbuild = callPackage ../development/tools/build-managers/msbuild { mono = mono6; };
 
   mosml = callPackage ../development/compilers/mosml { };
