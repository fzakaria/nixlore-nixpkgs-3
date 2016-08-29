From: "Balletie" <skip_meesie@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twmn: fix by running pre- and post-install hooks
Date: Mon, 29 Aug 2016 18:39:21 +0000
Message-ID: <18091.patch.32ee88e2d1ea@nixpkgs.nixlore.dev>
In-Reply-To: <18091@nixpkgs.nixlore.dev>
References: <18091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18091/commits/32ee88e2d1eadfd7d9b5a5fa76517fd9008ed174
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package had the same issue as described in issue #15744. The custom
installPhase doesn't call pre- and post-install hooks like it should.

The solution is also similar (see commit a1facf3).
---
 pkgs/applications/misc/twmn/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
index 06ae708db2bc..c38b97b0e980 100644
--- a/pkgs/applications/misc/twmn/default.nix
+++ b/pkgs/applications/misc/twmn/default.nix
@@ -16,8 +16,12 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/bin"
     cp bin/* "$out/bin"
+
+    runHook postInstall
   '';
 
   meta = {
