From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: 0.24.20 -> 0.25.3
Date: Fri, 25 Dec 2026 19:02:22 +0000
Message-ID: <607337.patch.a6b068cf0e59@nixpkgs.nixlore.dev>
In-Reply-To: <607337@nixpkgs.nixlore.dev>
References: <607337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607337/commits/a6b068cf0e591fd2a61b65dcb5a184be468c541b
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-small/package.nix | 1 -
 pkgs/by-name/mp/mpd/package.nix       | 8 +++-----
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-small/package.nix b/pkgs/by-name/mp/mpd-small/package.nix
index 441beb7bba8d..6949bd6e59fe 100644
--- a/pkgs/by-name/mp/mpd-small/package.nix
+++ b/pkgs/by-name/mp/mpd-small/package.nix
@@ -8,7 +8,6 @@ mpd.override {
   features = [
     "webdav"
     "curl"
-    "mms"
     "bzip2"
     "zzip"
     "nfs"
diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
index 3e6b26ddedbe..6dd9a0555a87 100644
--- a/pkgs/by-name/mp/mpd/package.nix
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -13,7 +13,6 @@
   curl,
   libcdio,
   libcdio-paranoia,
-  libmms,
   libnfs,
   liburing,
   samba,
@@ -86,7 +85,6 @@ let
     ];
     curl = [ curl ];
     io_uring = [ liburing ];
-    mms = [ libmms ];
     nfs = [ libnfs ];
     smbclient = [ samba ];
     # Archive support
@@ -197,13 +195,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd";
-  version = "0.24.20";
+  version = "0.25.3";
 
   src = fetchFromGitHub {
     owner = "MusicPlayerDaemon";
     repo = "MPD";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+Beui0eOdXrtdK4uCO34Kat/YCZlArgMHB7FxxLNC9g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EFybEhmYS4olM5Mmy5QQztdAQxjecrZ5uJDUbrKA3GE=";
   };
 
   buildInputs = [
