From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adding taskwarrior
Date: Thu, 11 Oct 2012 04:13:17 +0000
Message-ID: <144.patch.7b40d67d618a@nixpkgs.nixlore.dev>
In-Reply-To: <144@nixpkgs.nixlore.dev>
References: <144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144/commits/7b40d67d618ab80200380d8c219bae519c289155
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/task/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/misc/task/default.nix

diff --git a/pkgs/tools/misc/task/default.nix b/pkgs/tools/misc/task/default.nix
new file mode 100644
index 000000000000..529eacd377ed
--- /dev/null
+++ b/pkgs/tools/misc/task/default.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchurl, cmake}:
+
+stdenv.mkDerivation {
+  name = "task-2.1.2";
+
+  enableParallelBuilding = true;
+
+  src = fetchurl {
+    url = http://www.taskwarrior.org/download/task-2.1.2.tar.gz;
+    sha256 = "0diy72sgiyvfl6bdy7k3qwv3ijx2z1y477smkk6jsbbd9fsp2lfg";
+  };
+
+  buildInputs = [ cmake ];
+
+  meta = {
+    description = "GTD (getting things done) implementation";
+    homepage = http://taskwarrior.org;
+    license = stdenv.lib.licenses.mit;
+    maintainers = [stdenv.lib.maintainers.marcweber];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 504e64523944..1b9eca5e07cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1525,6 +1525,8 @@ let
     autoconf = autoconf213;
   };
 
+  task = callPackage ../tools/misc/task { };
+
   tcpdump = callPackage ../tools/networking/tcpdump { };
 
   /*
