From: "Gabriel Adomnicai" <gabesoft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Package for mmake
Date: Sat, 02 Sep 2017 19:30:52 +0000
Message-ID: <28904.patch.74041fad50ba@nixpkgs.nixlore.dev>
In-Reply-To: <28904@nixpkgs.nixlore.dev>
References: <28904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28904/commits/74041fad50baef0a2e520b117193f134ea265457
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mmake/default.nix | 40 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/misc/mmake/default.nix

diff --git a/pkgs/tools/misc/mmake/default.nix b/pkgs/tools/misc/mmake/default.nix
new file mode 100644
index 000000000000..6577a5a82c00
--- /dev/null
+++ b/pkgs/tools/misc/mmake/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "mmake-${version}";
+  version = "1.2.0";
+  baseurl = "https://github.com/tj/mmake/releases/download/v${version}";
+
+  src = if stdenv.system == "i686-linux" then fetchurl {
+    url = "${baseurl}/mmake_linux_386";
+    sha256 = "1sa1ilfjb4c6vbqc45l5qibvizkzp0sq41s4fj1r4gj9yw1sknf3";
+  } else if stdenv.system == "x86_64-linux" then fetchurl {
+    url = "${baseurl}/mmake_linux_amd64";
+    sha256 = "15gnzir4lckm24m8k8ssw51a9sfmqawh4qh9gkcx1h9zdwc9xxcz";
+  } else if stdenv.system == "i686-darwin" then fetchurl {
+    url = "${baseurl}/mmake_darwin_386";
+    sha256 = "0lg92dkdcbc0nf34qaw42n7rvhw8zqmbnjxdchrvnz6nlrwki0ix";
+  } else if stdenv.system == "x86_64-darwin" then fetchurl {
+    url = "${baseurl}/mmake_darwin_amd64";
+    sha256 = "1g569mqqw6m9488mx6mmj5mxcc29nyqb22r935aj4kbbxijf2asc";
+  } else if stdenv.system == "i686-openbsd" then fetchurl {
+    url = "${baseurl}/mmake_openbsd_386";
+    sha256 = "186k7f6mylkr210nsvsdsfq7x99wsvm9yy8awdp2in2z2bpd1nsm";
+  } else if stdenv.system == "x86_64-openbsd" then fetchurl {
+    url = "${baseurl}/mmake_openbsd_amd64";
+    sha256 = "1g3yyrh2k5ifay293brin79zvshnl0ky1gxw5lwz8ivwzvhlwi3f";
+  } else throw "platform ${stdenv.system} not supported!";
+
+  installPhase = ''
+    install -D $src $out/bin/mmake
+  '';
+
+  phases = [ "installPhase" ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/tj/mmake;
+    description = "Mmake is a small program which wraps make to provide additional functionality, such as user-friendly help output, remote includes, and eventually more. It otherwise acts as a pass-through to standard make.";
+    license = licenses.mit;
+    platforms = [ "i686-openbsd" "x86_64-darwin" "i686-darwin" "x86_64-linux" "i686-linux" "x86_64-openbsd" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38f874e62f43..6f807140adec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3275,6 +3275,8 @@ with pkgs;
 
   mktorrent = callPackage ../tools/misc/mktorrent { };
 
+  mmake = callPackage ../tools/misc/mmake { };
+
   modemmanager = callPackage ../tools/networking/modemmanager {};
 
   modsecurity_standalone = callPackage ../tools/security/modsecurity { };
