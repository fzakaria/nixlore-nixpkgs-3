From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] liblo: enable checks
Date: Wed, 09 Dec 2026 03:06:29 +0000
Message-ID: <599679.patch.e2c0ad685362@nixpkgs.nixlore.dev>
In-Reply-To: <599679@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679/commits/e2c0ad685362e27b468b7212770672b87c4fea7a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the multicast test so the suite can run in the build sandbox.

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/li/liblo/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index 28d999b7d966..a74273120c07 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     doxygen
   ];
 
-  doCheck = false; # fails 1 out of 3 tests
+  # The multicast test fails in the build sandbox.
+  configureFlags = [ "--disable-network-tests" ];
+  doCheck = true;
 
   meta = {
     description = "Lightweight library for Open Sound Control (OSC)";
