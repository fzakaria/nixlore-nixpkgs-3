From: =?utf-8?q?Nicol=C3=B2_Balzarotti?= <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumudvb: init at 2.0.0
Date: Tue, 29 Nov 2016 08:09:56 +0000
Message-ID: <20786.patch.9a2dac135e8e@nixpkgs.nixlore.dev>
In-Reply-To: <20786@nixpkgs.nixlore.dev>
References: <20786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20786/commits/9a2dac135e8e6e2d5c6f603a2faf1049cc7462cd
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mumudvb/default.nix | 23 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/video/mumudvb/default.nix

diff --git a/pkgs/applications/video/mumudvb/default.nix b/pkgs/applications/video/mumudvb/default.nix
new file mode 100644
index 000000000000..d62d0fc71aa2
--- /dev/null
+++ b/pkgs/applications/video/mumudvb/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  name = "mumudvb-${version}";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    repo = "MuMuDVB";
+    owner = "braice";
+    rev = "${version}";
+    sha256 = "0ym7xlpng0k2048wk77gcm0xbbjz6a766dl0qpdicmzc2bcj1l4m";
+  };
+
+  buildInputs = [ autoreconfHook ];
+
+  meta = {
+    description = "Redistributes streams from DVB or ATSC on a network";
+    homepage = http://mumudvb.net/;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.nico202 ] ;
+    license = stdenv.lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69abb1d39b28..e5fefd44aa0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13947,6 +13947,8 @@ in
       else null;
   };
 
+  mumudvb = callPackage ../applications/video/mumudvb { };
+
   musescore = qt55.callPackage ../applications/audio/musescore { };
 
   mutt = callPackage ../applications/networking/mailreaders/mutt { };
