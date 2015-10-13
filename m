From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] alsa-tools: do not mention phases explicitly
Date: Tue, 13 Oct 2015 09:39:09 +0000
Message-ID: <10369.patch.583f16a87fbd@nixpkgs.nixlore.dev>
In-Reply-To: <10369@nixpkgs.nixlore.dev>
References: <10369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10369/commits/583f16a87fbd40452f5397d796461d01515ce684
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index f3e014bde9dd..a21cbce06663 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -14,8 +14,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  phases = "unpackPhase patchPhase configurePhase buildPhase installPhase fixupPhase";
-
   buildInputs = [ alsaLib pkgconfig gtk gtk3 fltk13 ];
 
   patchPhase = ''
