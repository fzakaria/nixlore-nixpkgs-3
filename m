From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/50] gnuradio: comment about gui choice
Date: Sun, 05 Apr 2020 21:49:01 +0000
Message-ID: <84401.patch.b4d3f5283e2e@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/b4d3f5283e2eb0ded919f1775cb0dd83528acbc9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.7.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.7.nix b/pkgs/applications/radio/gnuradio/3.7.nix
index dc67aae772a0..5945907afcf2 100644
--- a/pkgs/applications/radio/gnuradio/3.7.nix
+++ b/pkgs/applications/radio/gnuradio/3.7.nix
@@ -37,7 +37,7 @@
 , enableChannels ? true
 , enableNoaa ? true
 , enablePager ? true
-, enableQtgui ? true
+, enableQtgui ? true # TODO: Should we disable this or wxgui by default?
 , qt4 ? null
 , qwt6_qt4 ? null
 , enableTrellis ? true
@@ -125,7 +125,6 @@ stdenv.mkDerivation rec {
   # checks fail due to error: `libgnuradio-runtime-..so: cannot open shared object file`
   doCheck = false;
 
-  # Framework path needed for qwt6_qt4 but not qwt5
   cmakeFlags = [
     "-DENABLE_PYTHON=${onOffBool enablePython}"
     "-DENABLE_GNURADIO_RUNTIME=${onOffBool enableRuntime}"
