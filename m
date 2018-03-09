From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overmind: init at 1.1.1
Date: Fri, 09 Mar 2018 17:10:12 +0000
Message-ID: <36672.patch.30a2f4692770@nixpkgs.nixlore.dev>
In-Reply-To: <36672@nixpkgs.nixlore.dev>
References: <36672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36672/commits/30a2f4692770c48cf6ce0bcd873f4fdec9f72347
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/overmind/default.nix | 29 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/system/overmind/default.nix

diff --git a/pkgs/tools/system/overmind/default.nix b/pkgs/tools/system/overmind/default.nix
new file mode 100644
index 000000000000..a07c2578703b
--- /dev/null
+++ b/pkgs/tools/system/overmind/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper,
+  which, tmux }:
+
+buildGoPackage rec {
+  name = "overmind-${version}";
+  version = "1.1.1";
+
+  goPackagePath = "github.com/DarthSim/overmind";
+
+  src = fetchFromGitHub {
+    owner = "DarthSim";
+    repo = "overmind";
+    rev = "v${version}";
+    sha256 = "0gdsbm54ln07jv1kgg53fiavx18xxw4f21lfcdl74ijk6bx4jbzv";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram ''${!outputBin}/bin/overmind --prefix PATH : \
+      ${stdenv.lib.makeBinPath [ which tmux ]}
+  '';
+
+  meta = {
+    description = "Process manager for Procfile-based applications and tmux";
+    homepage = https://github.com/DarthSim/overmind;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f464d3cb288..d19c287c7e0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4045,6 +4045,8 @@ with pkgs;
 
   otpw = callPackage ../os-specific/linux/otpw { };
 
+  overmind = callPackage ../tools/system/overmind {};
+
   owncloud = owncloud70;
 
   inherit (callPackages ../servers/owncloud { })
