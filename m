From: "Luke Sandell" <lasandell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change wsjtx derivation to use postPatch hook
Date: Sun, 31 Dec 2017 15:51:09 +0000
Message-ID: <33247.patch.a39b41b7f160@nixpkgs.nixlore.dev>
In-Reply-To: <33247@nixpkgs.nixlore.dev>
References: <33247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33247/commits/a39b41b7f16017a6b25950e19646cbb0ea231b9c
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wsjtx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wsjtx/default.nix b/pkgs/applications/misc/wsjtx/default.nix
index 729f6d1bc492..8a23134e3ed0 100644
--- a/pkgs/applications/misc/wsjtx/default.nix
+++ b/pkgs/applications/misc/wsjtx/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ fftw fftwFloat libusb1 qtbase qtmultimedia qtserialport ];
 
   # Composite build has its own patch step after it extracts the inner archives
-  patchPhase = "cp ${./wsjtx.patch} wsjtx.patch";
+  postPatch = "cp ${./wsjtx.patch} wsjtx.patch";
 
   meta = with stdenv.lib; {
     description = "Weak-signal digital communication modes for amateur radio";
