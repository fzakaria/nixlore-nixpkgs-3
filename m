From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smartmontools: enable structuredAttrs
Date: Tue, 15 Dec 2026 13:43:34 +0000
Message-ID: <602779.patch.fe0224732d75@nixpkgs.nixlore.dev>
In-Reply-To: <602779@nixpkgs.nixlore.dev>
References: <602779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602779/commits/fe0224732d756abb72acb1c867670c2a7f8e55a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartmontools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index dda9858aa188..8a838ead4406 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -100,6 +100,8 @@ stdenv.mkDerivation (finalAttrs: {
     ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH.drivedb" "--version=branch=$branch"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tools for monitoring the health of hard drives";
     homepage = "https://www.smartmontools.org/";
