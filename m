From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findutils: plug memory hole in find
Date: Thu, 16 Feb 2017 03:02:54 +0000
Message-ID: <22857.patch.7fd706b7f624@nixpkgs.nixlore.dev>
In-Reply-To: <22857@nixpkgs.nixlore.dev>
References: <22857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22857/commits/7fd706b7f624733c2c029f46d125344156678fa9
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/findutils/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 1271aa8c9863..367cdf45c339 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -8,6 +8,12 @@ stdenv.mkDerivation rec {
     sha256 = "178nn4dl7wbcw499czikirnkniwnx36argdnqgz4ik9i6zvwkm6y";
   };
 
+  patches = [ (fetchurl {
+    # https://bugs.launchpad.net/ubuntu/+source/findutils/+bug/1364492
+    url = https://launchpadlibrarian.net/304000719/find_bug.patch;
+    sha256 = "0dpq2kxsl4lr5wqjqkdjsvskl06xnrrglz5z6w2k58kf7336gqad";
+  }) ];
+
   nativeBuildInputs = [ coreutils ];
 
   doCheck = !stdenv.isDarwin;
