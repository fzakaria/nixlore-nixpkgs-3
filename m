From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvmtool: Init at 0.20200424
Date: Tue, 28 Apr 2020 07:38:19 +0000
Message-ID: <86174.patch.1b1fb1bf2c42@nixpkgs.nixlore.dev>
In-Reply-To: <86174@nixpkgs.nixlore.dev>
References: <86174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86174/commits/1b1fb1bf2c42370b8b356821d277b2ca5eee2d71
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/kvmtool/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/virtualization/kvmtool/default.nix

diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
new file mode 100644
index 000000000000..3c027d003207
--- /dev/null
+++ b/pkgs/applications/virtualization/kvmtool/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, dtc }:
+
+stdenv.mkDerivation rec {
+  pname = "kvmtool";
+  version = "0.20200424";
+
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/${pname}.git";
+    rev = "c0c45eed4f3fb799764979dec5cfb399071d6916";
+    sha256 = "0ir6aqvipss145r85324nw84k4ilzxa2rsa1wr5303p1h6gs0qkk";
+  };
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  buildInputs = [ dtc ];
+
+  meta = with stdenv.lib; {
+    description = "A lightweight tool for hosting KVM guests";
+    homepage =
+      "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/tree/README";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.chkno ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ed077889041..c85271159a6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20331,6 +20331,8 @@ in
 
   kubeless = callPackage ../applications/networking/cluster/kubeless { };
 
+  kvmtool = callPackage ../applications/virtualization/kvmtool { };
+
   k9s = callPackage ../applications/networking/cluster/k9s { };
 
   fluxctl = callPackage ../applications/networking/cluster/fluxctl { };
