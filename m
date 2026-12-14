From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipsw: 3.1.758 -> 3.1.763
Date: Mon, 14 Dec 2026 10:04:25 +0000
Message-ID: <602261.patch.e8e9fa3f70a9@nixpkgs.nixlore.dev>
In-Reply-To: <602261@nixpkgs.nixlore.dev>
References: <602261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602261/commits/e8e9fa3f70a970492bf3029e71ccf8236d256807
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipsw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipsw/package.nix b/pkgs/by-name/ip/ipsw/package.nix
index 242a8c519d2b..6d36474f6e99 100644
--- a/pkgs/by-name/ip/ipsw/package.nix
+++ b/pkgs/by-name/ip/ipsw/package.nix
@@ -6,21 +6,21 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.1.758";
+  version = "3.1.763";
   pname = "ipsw";
 
   src = fetchFromGitHub {
     owner = "blacktop";
     repo = "ipsw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z6dHuv7BgQeGDgV4YBhLfS/0ARMBmSCvxj2y90wSqiI=";
+    hash = "sha256-1nW4jkbOC2AVlaOGzMNXUMNPXmJjenIPvOp+41wMW5w=";
   };
 
   # Files behind the `sandbox` build tag import the closed-source pkg/sandbox,
   # which is not in the repository. `go mod vendor` resolves the imports of
   # every build tag and fails; `go mod download` does not.
   proxyVendor = true;
-  vendorHash = "sha256-vPOqMnaavcpvJ7Qg5OYa63jXRsrrJQYg26V7MaTAvl0=";
+  vendorHash = "sha256-2UMe20Kc0nss+SR1EHWwWN+4O4TpT8vljxo7EATdjCs=";
 
   ldflags = [
     "-s"
