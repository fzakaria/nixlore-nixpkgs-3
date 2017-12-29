From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mingw-w64: Disable stack hardening of the runtime
Date: Fri, 29 Dec 2017 14:45:20 +0000
Message-ID: <33167.patch.2e0ebc0532f8@nixpkgs.nixlore.dev>
In-Reply-To: <33167@nixpkgs.nixlore.dev>
References: <33167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33167/commits/2e0ebc0532f89e4073cbea3f0ef1074a7a21dd8a
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do this because it is built with the static stage
---
 pkgs/os-specific/windows/mingw-w64/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 6e21826381b6..53050435256f 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -4,4 +4,5 @@ stdenv.mkDerivation {
   inherit (callPackage ./common.nix {}) name src;
   buildInputs = [ windows.mingw_w64_headers ];
   dontStrip = true;
+  hardeningDisable = [ "stackprotector" "fortify" ];
 }
