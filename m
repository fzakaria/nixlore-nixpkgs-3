From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipsw: 3.1.758 -> 3.1.761
Date: Mon, 14 Dec 2026 10:04:25 +0000
Message-ID: <602261.patch.4d37427f3d17@nixpkgs.nixlore.dev>
In-Reply-To: <602261@nixpkgs.nixlore.dev>
References: <602261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602261/commits/4d37427f3d17ac12ae1d70918498ae7a81deeb95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipsw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipsw/package.nix b/pkgs/by-name/ip/ipsw/package.nix
index 242a8c519d2b..13002600bd00 100644
--- a/pkgs/by-name/ip/ipsw/package.nix
+++ b/pkgs/by-name/ip/ipsw/package.nix
@@ -6,21 +6,21 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.1.758";
+  version = "3.1.761";
   pname = "ipsw";
 
   src = fetchFromGitHub {
     owner = "blacktop";
     repo = "ipsw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z6dHuv7BgQeGDgV4YBhLfS/0ARMBmSCvxj2y90wSqiI=";
+    hash = "sha256-J1GRfsShxqnA/bEyEWn25X2jfDaZNgLvjTfaY7BA3lY=";
   };
 
   # Files behind the `sandbox` build tag import the closed-source pkg/sandbox,
   # which is not in the repository. `go mod vendor` resolves the imports of
   # every build tag and fails; `go mod download` does not.
   proxyVendor = true;
-  vendorHash = "sha256-vPOqMnaavcpvJ7Qg5OYa63jXRsrrJQYg26V7MaTAvl0=";
+  vendorHash = "sha256-/MxmIsPjjVKDfmkTRm9n8dKelRfdmEYmfTUOnOMRt+Y=";
 
   ldflags = [
     "-s"
