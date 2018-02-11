From: "DarkScythe97" <darknx97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxipng: init at 1.0.0
Date: Sun, 11 Feb 2018 03:58:31 +0000
Message-ID: <34829.patch.1d26d7fd0b76@nixpkgs.nixlore.dev>
In-Reply-To: <34829@nixpkgs.nixlore.dev>
References: <34829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34829/commits/1d26d7fd0b768b930662b24b00c0a9476be247ac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/oxipng/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/graphics/oxipng/default.nix

diff --git a/pkgs/tools/graphics/oxipng/default.nix b/pkgs/tools/graphics/oxipng/default.nix
new file mode 100644
index 000000000000..0458c2fdf997
--- /dev/null
+++ b/pkgs/tools/graphics/oxipng/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+	version = "1.0.0";
+	name = "oxipng-${version}";
+
+	src = fetchFromGitHub {
+		owner = "shssoichiro";
+		repo = "oxipng";
+		rev = "v${version}";
+		sha256 = "1w3y9qy72sfz6zv1iizp843fd39rf1qfh7b9mllbn5w8w4hd658w";
+	};
+
+	cargoSha256 = "0mj45svb0nly3cl5d1fmm7nh2zswxpgb56g9xnb4cks5186sn5fi";
+
+	meta = with stdenv.lib; {
+		homepage = https://github.com/shssoichiro/oxipng;
+		description = "A lossless PNG compression optimizer";
+		license = licenses.mit;
+		platforms = platforms.all;
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c096bdea231c..389bf111f682 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3968,6 +3968,8 @@ with pkgs;
 
   owncloud-client = libsForQt5.callPackage ../applications/networking/owncloud-client { };
 
+  oxipng = callPackage ../tools/graphics/oxipng { };
+
   p2pvc = callPackage ../applications/video/p2pvc {};
 
   p7zip = callPackage ../tools/archivers/p7zip { };
