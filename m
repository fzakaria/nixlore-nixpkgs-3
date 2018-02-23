From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] apulse: trace missing API calls
Date: Fri, 23 Feb 2018 04:04:38 +0000
Message-ID: <35374.patch.2c42f94de62e@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374/commits/2c42f94de62e3cf293726ce680f811c64265e232
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/apulse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/apulse/default.nix b/pkgs/misc/apulse/default.nix
index 8c795cf92884..d4a2ecc00317 100644
--- a/pkgs/misc/apulse/default.nix
+++ b/pkgs/misc/apulse/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ alsaLib glib ];
 
+  cmakeFlags = [ "-DWITH_TRACE=1" ];
+
   meta = with stdenv.lib; {
     description = "PulseAudio emulation for ALSA";
     homepage = https://github.com/i-rinat/apulse;
