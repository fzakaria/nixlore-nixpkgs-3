From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irori-unwrapped: omit unwind tables to reduce size
Date: Thu, 17 Dec 2026 15:12:31 +0000
Message-ID: <603810.patch.6791d28fc2c7@nixpkgs.nixlore.dev>
In-Reply-To: <603810@nixpkgs.nixlore.dev>
References: <603810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603810/commits/6791d28fc2c727c9aca643aefbb9866cb382ea0d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 46fd773c93c5..96738db338e1 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -96,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_LTO = "thin";
   }
   // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    RUSTFLAGS = "-C link-arg=-fuse-ld=lld -C link-arg=-Wl,--icf=safe -C link-arg=-Wl,-z,pack-relative-relocs";
+    RUSTFLAGS = "-C link-arg=-fuse-ld=lld -C link-arg=-Wl,--icf=safe -C link-arg=-Wl,-z,pack-relative-relocs -C force-unwind-tables=no";
   };
 
   nativeCheckInputs = [
