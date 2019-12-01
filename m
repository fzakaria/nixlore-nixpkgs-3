From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] knock: init at 0.7.8
Date: Sun, 01 Dec 2019 17:10:22 +0000
Message-ID: <74793.patch.165d36ceba2c@nixpkgs.nixlore.dev>
In-Reply-To: <74793@nixpkgs.nixlore.dev>
References: <74793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74793/commits/165d36ceba2ce2ba251a118204b4c65c910f86e4
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/knock/default.nix | 31 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/security/knock/default.nix

diff --git a/pkgs/tools/security/knock/default.nix b/pkgs/tools/security/knock/default.nix
new file mode 100644
index 000000000000..e7bb22db238a
--- /dev/null
+++ b/pkgs/tools/security/knock/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, autoreconfHook, libpcap }:
+
+stdenv.mkDerivation rec {
+  pname = "knock";
+  version = "0.7.8";
+
+  src = fetchFromGitHub {
+    owner = "jvinet";
+    repo = pname;
+    rev = "258a27e5a47809f97c2b9f2751a88c2f94aae891";
+    sha256 = "0h24b4g08j8x4bkbd17g7qak3asz8as61knm12vq8cf3fgn5d59q";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ libpcap ];
+
+  meta = with lib; {
+    description = "A port-knocking daemon";
+    longDescription = ''
+      This is a port-knocking server/client. Port-knocking is a method where a
+      server can sniff one of its interfaces for a special "knock" sequence of
+      port-hits. When detected, it will run a specified event bound to that
+      port knock sequence. These port-hits need not be on open ports, since we
+      use libpcap to sniff the raw interface traffic.
+    '';
+    homepage = "http://www.zeroflux.org/projects/knock";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5353048d830a..086d78cdb6cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4324,6 +4324,8 @@ in
 
   klystrack = callPackage ../applications/audio/klystrack { };
 
+  knock = callPackage ../tools/security/knock { };
+
   knockknock = callPackage ../tools/security/knockknock { };
 
   kore = callPackage ../development/web/kore { };
