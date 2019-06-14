From: "Brian Jones" <brian@uncannyworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/networking/cluster/habitat/default.nix
Date: Fri, 14 Jun 2019 00:31:16 +0000
Message-ID: <63105.patch.01db208b31a1@nixpkgs.nixlore.dev>
In-Reply-To: <63105@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105/commits/01db208b31a1a1064de9a0b67960e3208b0974ae
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Pierre <pierreis@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/habitat/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index d63b8be1e274..53524a3cf618 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -16,7 +16,11 @@ buildRustPackage rec {
   cargoSha256 = "04a48drfx6cz4m51iffhr472jb5ar5yfd2588qm5pkhdkmvv6kx2";
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libsodium libarchive openssl zeromq ];
+  buildInputs = [
+    libsodium libarchive openssl zeromq
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
 
   cargoBuildFlags = ["--package hab"];
 
