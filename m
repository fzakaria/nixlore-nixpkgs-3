From: "Benjamin Cahill" <ben@benjamincahill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmlint: Install to /bin, not /usr/bin
Date: Fri, 28 Jun 2013 21:51:37 +0000
Message-ID: <688.patch.baf822a28743@nixpkgs.nixlore.dev>
In-Reply-To: <688@nixpkgs.nixlore.dev>
References: <688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/688/commits/baf822a28743816924f71237f9541d70b00a5bf8
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rmlint/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index a1cf21aa64a1..805bcf6b01cb 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -8,6 +8,11 @@ stdenv.mkDerivation rec {
     sha256 = "bea39a5872b39d3596e756f242967bc5bde6febeb996fdcd63fbcf5bfdc75f01";
   };
 
+  preConfigure = ''
+    substituteInPlace Makefile.in \
+      --replace "/usr/" "/"
+  '';
+
   makeFlags="DESTDIR=$(out)";
 
   meta = {
