From: "Giulio Eulisse" <giulio.eulisse@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpssh: init at 1.3.3
Date: Tue, 04 Jun 2019 13:52:39 +0000
Message-ID: <62662.patch.44f49b3a49eb@nixpkgs.nixlore.dev>
In-Reply-To: <62662@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662/commits/44f49b3a49eb6d02bd17f33667d08a72b61d07d7
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mpssh/default.nix | 39 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/networking/mpssh/default.nix

diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
new file mode 100644
index 000000000000..f4be98e22ef3
--- /dev/null
+++ b/pkgs/tools/networking/mpssh/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, openssh }:
+
+stdenv.mkDerivation rec {
+  pname = "mpssh";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    sha256 = "0iibzb9qrwf9wsmp2b8j76qw66ql8fw5jx02x82a22fsaznb5dng";
+    rev = "${version}";
+    repo = pname;
+    owner = "ndenev";
+  };
+
+  buildInputs = [ openssh ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace /usr/local $out
+    substituteInPlace Makefile --replace "-o root" ""
+    '';
+
+  makeFlags = "CC=cc LD=cc BIN=$(out)/bin SSHPATH=${openssh}/bin/ssh SCPPATH=${openssh}/bin/scp";
+
+  meta = {
+    homepage = "https://github.com/ndenev/mpssh";
+    description = "Mass Parallel SSH";
+    license = stdenv.lib.licenses.bsd3;
+
+    longDescription = ''
+      mpssh is a parallel ssh tool. What it does is connecting to a number of hosts
+      specified in the hosts file and execute the same command on all of them,
+      showing a nicely formatted output with each line prepended with the hostname
+      that produced the line. It is also possible to specify a script on the local filesystem
+      that will be first scp copied to the remote host and then executed.
+    '';
+
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.ktf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7589bc50e3fb..f0bc05dd5537 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4627,6 +4627,8 @@ in
 
   mpw = callPackage ../tools/security/mpw { };
 
+  mpssh = callPackage ../tools/networking/mpssh { };
+
   mr = callPackage ../applications/version-management/mr { };
 
   mrtg = callPackage ../tools/misc/mrtg { };
