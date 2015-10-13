From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] alsa-tools: remove non-effective parallelBuilding statement
Date: Tue, 13 Oct 2015 09:39:10 +0000
Message-ID: <10369.patch.d2a17851335a@nixpkgs.nixlore.dev>
In-Reply-To: <10369@nixpkgs.nixlore.dev>
References: <10369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10369/commits/d2a17851335a9242262709bf707c338fd6a3f72f
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index a21cbce06663..a2e49f465e46 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -12,8 +12,6 @@ stdenv.mkDerivation rec {
     sha256 = "1lgvyb81md25s9ciswpdsbibmx9s030kvyylf0673w3kbamz1awl";
   };
 
-  enableParallelBuilding = true;
-
   buildInputs = [ alsaLib pkgconfig gtk gtk3 fltk13 ];
 
   patchPhase = ''
