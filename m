From: "Mesh33" <vincent.turrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adding buildtorrent to Nixpkgs
Date: Wed, 19 Apr 2017 21:44:27 +0000
Message-ID: <25038.patch.360be294bd15@nixpkgs.nixlore.dev>
In-Reply-To: <25038@nixpkgs.nixlore.dev>
References: <25038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25038/commits/360be294bd155e32db038006e5c805617c2805e0
X-GitHub-Login: Mesh33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/networking/buildtorrent/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/tools/networking/buildtorrent/default.nix

diff --git a/pkgs/tools/networking/buildtorrent/default.nix b/pkgs/tools/networking/buildtorrent/default.nix
new file mode 100644
index 000000000000..df2324558f06
--- /dev/null
+++ b/pkgs/tools/networking/buildtorrent/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl }:
+
+let version = "0.8"; in
+
+stdenv.mkDerivation rec {
+	name = "buildtorrent";
+
+	src = fetchurl {
+		url = "http://mathr.co.uk/blog/code/${name}-${version}.tar.gz";
+		sha256 = "e8e27647bdb38873ac570d46c1a9689a92b01bb67f59089d1cdd08784f7052d0";
+	};
+
+	meta = {
+		description = "A simple commandline torrent creator";
+		homepage = http://mathr.co.uk/blog/torrent.html;
+		license = stdenv.lib.licenses.gpl3Plus;
+		platforms = stdenv.lib.platforms.all;
+	};
+}
