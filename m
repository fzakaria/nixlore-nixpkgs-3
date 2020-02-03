From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfsshell: init at 1.1.0
Date: Mon, 03 Feb 2020 04:08:39 +0000
Message-ID: <79142.patch.14a416884691@nixpkgs.nixlore.dev>
In-Reply-To: <79142@nixpkgs.nixlore.dev>
References: <79142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79142/commits/14a41688469101846a0679b0d5728c6c26245188
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/pfsshell/default.nix | 24 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/filesystems/pfsshell/default.nix

diff --git a/pkgs/tools/filesystems/pfsshell/default.nix b/pkgs/tools/filesystems/pfsshell/default.nix
new file mode 100644
index 000000000000..d9359ae84980
--- /dev/null
+++ b/pkgs/tools/filesystems/pfsshell/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, meson, ninja }:
+
+stdenv.mkDerivation rec {
+  version = "1.1.0";
+  pname = "pfsshell";
+
+  src = fetchFromGitHub {
+    owner = "uyjulian";
+    repo = "pfsshell";
+    rev = "v${version}";
+    sha256 = "10bkihb6qwh2difmrrxsaszq1rhgq0gw55l1hry0nilkr7l6i62v";
+  };
+
+  nativeBuildInputs = [ meson ninja ];
+  hardeningDisable = [ "format" "fortify" ];
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "PFS (PlayStation File System) shell for POSIX-based systems";
+    platforms = platforms.unix;
+    license = licenses.gpl2; #The APA, PFS, and iomanX libraries are licensed under the The Academic Free License version 2.
+    maintainers = with maintainers; [ genesis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2feb885ba5dd..140b88037187 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8730,6 +8730,8 @@ in
 
   pforth = callPackage ../development/compilers/pforth {};
 
+  pfsshell = callPackage ../tools/filesystems/pfsshell {};
+
   picat = callPackage ../development/compilers/picat { };
 
   ponyc = callPackage ../development/compilers/ponyc {
