From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add sha256 hash to winetricks.
Date: Sat, 30 Mar 2013 19:01:06 +0000
Message-ID: <426.patch.51229692ca23@nixpkgs.nixlore.dev>
In-Reply-To: <426@nixpkgs.nixlore.dev>
References: <426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426/commits/51229692ca23e4e94697ede1148483e9e6356ece
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/misc/emulators/wine/winetricks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/emulators/wine/winetricks.nix b/pkgs/misc/emulators/wine/winetricks.nix
index 8a0901ddb803..71cc2767f698 100644
--- a/pkgs/misc/emulators/wine/winetricks.nix
+++ b/pkgs/misc/emulators/wine/winetricks.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchsvn {
     url = "http://winetricks.googlecode.com/svn/trunk";
     inherit rev;
+    sha256 = "01v13qw4sxmfm09g9amqycnzy743gdrhvv23rjr9255dzlrj1s8f";
   };
 
   buildInputs = [ perl which ];
