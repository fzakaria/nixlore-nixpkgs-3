From: "linarcx" <linarcx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixbox: init at unstable-2019-04-20
Date: Sun, 21 Apr 2019 16:18:19 +0000
Message-ID: <59967.patch.554664ab5fe8@nixpkgs.nixlore.dev>
In-Reply-To: <59967@nixpkgs.nixlore.dev>
References: <59967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59967/commits/554664ab5fe8b007945522364cb67c3ea0a18ea5
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nixbox/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/nixbox/default.nix

diff --git a/pkgs/applications/misc/nixbox/default.nix b/pkgs/applications/misc/nixbox/default.nix
new file mode 100644
index 000000000000..620e83f937a7
--- /dev/null
+++ b/pkgs/applications/misc/nixbox/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "nixbox";
+  version = "unstable-2019-04-20";
+
+  src = fetchFromGitHub {
+    owner = "LinArcX";
+    repo = pname;
+    rev = "c9a202e59b635816708b49da370029f1412fa372";
+    sha256 = "1glr0kz9r0bs3pzq8l76hpl6hwh47p65snvp4riqzxpcjxywgh86";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    chmod +x nixbox
+    cp nixbox $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/LinArcX/nixbox;
+    description = "A menu driven shell script to manage nixos operations";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.linarcx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c048f4431612..2f5b8c2def9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4587,6 +4587,8 @@ in
 
   ngrok-1 = callPackage ../tools/networking/ngrok-1 { };
 
+  nixbox = callPackage ../applications/misc/nixbox { };
+
   noice = callPackage ../applications/misc/noice { };
 
   noip = callPackage ../tools/networking/noip { };
