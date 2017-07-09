From: "bugworm" <bugworm@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added antigen
Date: Sun, 09 Jul 2017 20:01:19 +0000
Message-ID: <27266.patch.307752c90035@nixpkgs.nixlore.dev>
In-Reply-To: <27266@nixpkgs.nixlore.dev>
References: <27266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27266/commits/307752c90035a3abac8f24836f43f83a5aa20f77
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/antigen/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/shells/antigen/default.nix

diff --git a/pkgs/shells/antigen/default.nix b/pkgs/shells/antigen/default.nix
new file mode 100644
index 000000000000..6e0e705af669
--- /dev/null
+++ b/pkgs/shells/antigen/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "2.2.1";
+  name = "antigen";
+
+  src = fetchurl {
+    url = "git.io/antigen";
+    sha256 = "0phnijkdl6w3cfbwakdvc86hazdn6y42bqnr1g3wynax5jr56xqm";
+  };
+  phases = "installPhase";
+
+  installPhase = ''
+    outdir=$out/share/antigen
+
+    mkdir -p $outdir
+    cp $src $outdir/antigen.zsh
+  '';
+
+  meta = {
+    description = "The plugin manager for zsh.";
+    homepage = http://antigen.sharats.me;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52df066c74d1..c64582daa514 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1139,6 +1139,8 @@ with pkgs;
     utillinux = utillinuxMinimal;
   };
 
+  antigen = callPackage ../shells/antigen { };
+
   apparix = callPackage ../tools/misc/apparix { };
 
   appdata-tools = callPackage ../tools/misc/appdata-tools { };
