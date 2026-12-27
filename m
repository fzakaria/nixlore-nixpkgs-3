From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] limine-install-ng: add updateScript
Date: Sun, 27 Dec 2026 09:17:02 +0000
Message-ID: <607971.patch.f2bf1e0c03c6@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/f2bf1e0c03c67d43a360a6303a565a5cc209e4f4
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091702._JxIpLAwKtkteWix5soViLo4yg-lWZXZhhH_W_yJd-Q@z>

---
 pkgs/by-name/li/limine-install-ng/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/limine-install-ng/package.nix b/pkgs/by-name/li/limine-install-ng/package.nix
index 9652724d8e85..866f4abeb35d 100644
--- a/pkgs/by-name/li/limine-install-ng/package.nix
+++ b/pkgs/by-name/li/limine-install-ng/package.nix
@@ -4,6 +4,7 @@
   clippy,
   limine,
   nixosTests,
+  inTreeCargoUpdater,
 }:
 
 rustPlatform.buildRustPackage {
@@ -22,6 +23,11 @@ rustPlatform.buildRustPackage {
     cargo clippy --all-targets -- -Dwarnings
   '';
 
+  passthru.updateScript = inTreeCargoUpdater {
+    crateDir = ./.;
+    packageFile = ./package.nix;
+  };
+
   passthru.tests = nixosTests.limine.ng;
 
   meta = {
