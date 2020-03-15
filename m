From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faustCompressors: temp fix for build
Date: Sun, 15 Mar 2020 13:01:13 +0000
Message-ID: <82652.patch.4c7f197ae02f@nixpkgs.nixlore.dev>
In-Reply-To: <82652@nixpkgs.nixlore.dev>
References: <82652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82652/commits/4c7f197ae02fbcb200ff57e84c789fe46cbd2a1f
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new faust is more strict on it's code checking:
https://github.com/grame-cncm/faust/issues/407

This commit temporarily hacks out some now broken code
---
 .../audio/magnetophonDSP/faustCompressors/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix b/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
index fece392ab1cc..9b1e724f4942 100644
--- a/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ faust2jaqt faust2lv2 ];
 
   buildPhase = ''
+    echo "hack out autoComp.dsp due to https://github.com/grame-cncm/faust/issues/407 "
+    rm autoComp.dsp
     for f in *.dsp;
     do
       echo "compiling standalone from" $f
