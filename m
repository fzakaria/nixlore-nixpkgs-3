From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mono: this bug looks outdated, 5.x branch looks not affected
Date: Sat, 10 Mar 2018 00:12:25 +0000
Message-ID: <36711.patch.e42754e80d18@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711/commits/e42754e80d18187a898b89c9e70a8fe79c197b71
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mono/generic-cmake.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/mono/generic-cmake.nix b/pkgs/development/compilers/mono/generic-cmake.nix
index 7621bd56d47b..f9694ca78471 100644
--- a/pkgs/development/compilers/mono/generic-cmake.nix
+++ b/pkgs/development/compilers/mono/generic-cmake.nix
@@ -20,9 +20,6 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = if stdenv.isDarwin then "" else "-lgcc_s" ;
 
-  # To overcome the bug https://bugzilla.novell.com/show_bug.cgi?id=644723
-  dontDisableStatic = true;
-
   # In fact I think this line does not help at all to what I
   # wanted to achieve: have mono to find libgdiplus automatically
   configureFlags = [
