From: "Maximilian Bode" <maximilian.bode@tngtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adr-tools: init at 2.1.0
Date: Mon, 16 Apr 2018 19:44:13 +0000
Message-ID: <39014.patch.38ef8798e8d7@nixpkgs.nixlore.dev>
In-Reply-To: <39014@nixpkgs.nixlore.dev>
References: <39014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39014/commits/38ef8798e8d7edf09a4e70c7622b0e8bfaa5a129
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/adr-tools/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/adr-tools/default.nix

diff --git a/pkgs/applications/misc/adr-tools/default.nix b/pkgs/applications/misc/adr-tools/default.nix
new file mode 100644
index 000000000000..b41a72eea608
--- /dev/null
+++ b/pkgs/applications/misc/adr-tools/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "adr-tools-${version}";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "npryce";
+    repo = "adr-tools";
+    rev = "${version}";
+    sha256 = "19hs7fv8j1hw7gj0rr8vqfsxi1axkpg7rli0705nlcnxd9yc7rx6";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp src/* "$out/bin"
+  '';
+
+  meta = {
+    homepage = https://github.com/npryce/adr-tools;
+    description = "Command-line tools for working with Architecture Decision Records";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.mbode ];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0345c91362e5..31431b238a8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14674,6 +14674,8 @@ with pkgs;
 
   adobe-reader = callPackage_i686 ../applications/misc/adobe-reader { };
 
+  adr-tools = callPackage ../applications/misc/adr-tools { };
+
   masterpdfeditor = libsForQt5.callPackage ../applications/misc/masterpdfeditor { };
 
   aeolus = callPackage ../applications/audio/aeolus { };
