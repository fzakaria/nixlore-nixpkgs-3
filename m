From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvirt: actually enable structuredAttrs
Date: Sun, 27 Dec 2026 10:52:29 +0000
Message-ID: <607994.patch.24bdd5e62ea1@nixpkgs.nixlore.dev>
In-Reply-To: <607994@nixpkgs.nixlore.dev>
References: <607994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607994/commits/24bdd5e62ea162be4afb66823b3c7fc47c4b768b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index f38509fe4e1a..d6ee2325594b 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -407,7 +407,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.libvirtd = nixosTests.libvirtd;
 
-  structuredAttrs = true;
+  __structuredAttrs = true;
 
   meta = {
     description = "Toolkit to interact with the virtualization capabilities of recent versions of Linux and other OSes";
