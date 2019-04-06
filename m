From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] packr: init at 2.1.0
Date: Sat, 06 Apr 2019 08:42:18 +0000
Message-ID: <59054.patch.e1cd23414630@nixpkgs.nixlore.dev>
In-Reply-To: <59054@nixpkgs.nixlore.dev>
References: <59054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59054/commits/e1cd2341463006c5b7a05c46093ec452acb56055
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/packr/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/misc/packr/default.nix

diff --git a/pkgs/development/tools/misc/packr/default.nix b/pkgs/development/tools/misc/packr/default.nix
new file mode 100644
index 000000000000..73b1b880522d
--- /dev/null
+++ b/pkgs/development/tools/misc/packr/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchFromGitHub, buildGoModule }:
+
+let
+  owner = "gobuffalo";
+  pname = "packr";
+  version = "2.1.0";
+in
+buildGoModule rec {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0i95hqwc2r7h8f2d9jyriryrlwb4s93mbr84r1a76dg7y1phadll";
+  };
+
+  sourceRoot = "source/v2";
+  modSha256 = "11dpcms3pjcfsy40f1l5hhva3qanc3h4s9wkwmwgp2r79i7f1gyj";
+
+  # Requires a valid GOROOT at runtime, and silently fails without
+  # one.
+  allowGoReference = true;
+
+  modAttrs = {
+    # `go mod download` consistently misses this one
+    postBuild = ''
+      go mod download 'github.com/spf13/pflag@v1.0.3'
+    '';
+  };
+
+  meta = with stdenv.lib; {
+    description = ''
+      The simple and easy way to embed static files into Go binaries.
+    '';
+    platforms = platforms.unix;
+    license = licenses.mit;
+    homepage = https://github.com/gobuffalo/packr;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 834418a364d6..24239a2578b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8433,6 +8433,8 @@ in
 
   mspdebug = callPackage ../development/misc/msp430/mspdebug.nix { };
 
+  packr = callPackage ../development/tools/misc/packr { };
+
   pharo-vms = callPackage ../development/pharo/vm { };
   pharo = pharo-vms.multi-vm-wrapper;
   pharo-cog32 = pharo-vms.cog32;
