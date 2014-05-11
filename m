From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use 0.5 archive of jmtpfs
Date: Sun, 11 May 2014 19:37:52 +0000
Message-ID: <2618.patch.ce5dd5681e7a@nixpkgs.nixlore.dev>
In-Reply-To: <2618@nixpkgs.nixlore.dev>
References: <2618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2618/commits/ce5dd5681e7a6069df337aabf5e7e434630574ac
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/jmtpfs/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/jmtpfs/default.nix b/pkgs/tools/filesystems/jmtpfs/default.nix
index 904ade20048b..5ee793977071 100644
--- a/pkgs/tools/filesystems/jmtpfs/default.nix
+++ b/pkgs/tools/filesystems/jmtpfs/default.nix
@@ -7,11 +7,9 @@ stdenv.mkDerivation rec {
   version = "0.5";
   name = "jmtpfs-${version}";
 
-  rev = "928fb8f2eec34232e3b2cecc121195caa8865e15";
-
   src = fetchurl {
-    url = "https://github.com/JasonFerrara/jmtpfs/archive/${rev}.zip";
-    sha256 = "11904f8pkb84gah0h1m7s1hwkp9wa6dzcjj6d8nk4r37lqbillxc";
+    url = "https://github.com/JasonFerrara/jmtpfs/archive/v0.5.zip";
+    sha256 = "09fw4g350mjz1mnga7ws5nvnsnfzs8s7cscl300mas1m9s6vmhz6";
   };
 
   buildInputs = [ autoconf automake file fuse libmtp pkgconfig unzip ];
