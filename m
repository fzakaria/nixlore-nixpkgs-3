From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.socket: accept Darwin broadcast connection errno
Date: Sun, 20 Dec 2026 07:59:23 +0000
Message-ID: <604972.patch.6a4462ddf846@nixpkgs.nixlore.dev>
In-Reply-To: <604972@nixpkgs.nixlore.dev>
References: <604972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604972/commits/6a4462ddf8460f8405dde80a42dec7a951203e61
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..556d2134f357 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -24,6 +24,14 @@ self: super:
 
     double-conversion = addExtraLibrary pkgs.libcxx super.double-conversion;
 
+    # Darwin rejects TCP connections to INADDR_NONE (the broadcast address)
+    # with EAFNOSUPPORT. Keep the failed-connect assertion and both suites.
+    # https://github.com/lpeterse/haskell-socket/pull/72
+    socket = appendPatch (pkgs.fetchpatch {
+      url = "https://github.com/lpeterse/haskell-socket/commit/2afc6c5751cf7f4c002a6817819d33bfe2418962.patch";
+      hash = "sha256-AXauNac1UJnKbjl5GnzvfP+I+S/FOGLnUiwPxl9GjuM=";
+    }) super.socket;
+
     # darwin doesn't have sub-second resolution
     # https://github.com/hspec/mockery/issues/11
     mockery = overrideCabal (drv: {
