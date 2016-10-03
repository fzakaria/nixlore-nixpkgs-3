From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] flashplayer: preferLocalBuild = true;
Date: Mon, 03 Oct 2016 16:54:32 +0000
Message-ID: <19199.patch.a745f87b7f6c@nixpkgs.nixlore.dev>
In-Reply-To: <19199@nixpkgs.nixlore.dev>
References: <19199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19199/commits/a745f87b7f6c67e602fd45e93757a5749c89bd9c
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builder does almost nothing, and I hate to have to copy hundreds of
megabytes to a builds slave because of that.
---
 .../browsers/mozilla-plugins/flashplayer-11/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
index aa724c2d3c5a..39a917394681 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   dontPatchELF = true;
 
+  preferLocalBuild = true;
+
   outputs = [ "out" ] ++ lib.optional is-i686 "sa";
 
   installPhase = ''
