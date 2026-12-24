From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-twirp: drop
Date: Thu, 24 Dec 2026 19:11:54 +0000
Message-ID: <607001.patch.8e5ae4ac657b@nixpkgs.nixlore.dev>
In-Reply-To: <607001@nixpkgs.nixlore.dev>
References: <607001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607001/commits/8e5ae4ac657bc686e41a850bef8018d7ceb3e767
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked broken since Nov 2025. Gets orphaned in:
https://github.com/NixOS/nixpkgs/pull/605725
---
 pkgs/by-name/pr/protoc-gen-twirp/package.nix | 37 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/pr/protoc-gen-twirp/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-twirp/package.nix b/pkgs/by-name/pr/protoc-gen-twirp/package.nix
deleted file mode 100644
index 4e5fe532f04e..000000000000
--- a/pkgs/by-name/pr/protoc-gen-twirp/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "protoc-gen-twirp";
-  version = "8.1.3";
-
-  src = fetchFromGitHub {
-    owner = "twitchtv";
-    repo = "twirp";
-    rev = "v${version}";
-    sha256 = "sha256-p3gHVHGBHakOOQnJAuMK7vZumNXN15mOABuEHUG0wNs=";
-  };
-
-  postPatch = ''
-    go mod init github.com/twitchtv/twirp
-  '';
-
-  vendorHash = null;
-
-  subPackages = [
-    "protoc-gen-twirp"
-  ];
-
-  meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
-    description = "Simple RPC framework with protobuf service definitions";
-    mainProgram = "protoc-gen-twirp";
-    homepage = "https://github.com/twitchtv/twirp";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jojosch ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8085559ba629..fb519aaacf33 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2406,6 +2406,7 @@ mapAliases {
   protobuf_24 = throw "'protobuf_24' has been removed from nixpkgs. Consider using a more recent version of the protobuf library"; # Added 2025-07-14
   protobuf_26 = throw "'protobuf_26' has been removed from nixpkgs. Consider using a more recent version of the protobuf library"; # Added 2025-06-29
   protobuf_28 = throw "'protobuf_28' has been removed from nixpkgs. Consider using a more recent version of the protobuf library"; # Added 2025-06-14
+  protoc-gen-twirp = throw "'protoc-gen-twirp' has been removed because it was broken for over a year"; # Added 2026-12-24
   protoc-gen-twirp_swagger = throw "'protoc-gen-twirp_swagger' has been removed as it was replaced upstream."; # Added 2026-09-04
   proton-caller = throw "'proton-caller' has been removed from nixpkgs due to being unmaintained and lack of upstream maintenance."; # Added 2025-09-25
   proton-vpn-local-agent = throw "'proton-vpn-local-agent' has been renamed to 'python3Packages.proton-vpn-local-agent'"; # Converted to throw 2025-10-26
