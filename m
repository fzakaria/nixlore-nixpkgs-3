From: "pants" <145909640+thomasPeelmanUCLL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add OpenSSL 3 to the wrapper library path
Date: Sat, 02 Jan 2027 15:54:22 +0000
Message-ID: <610664.patch.be0c2e61401d@nixpkgs.nixlore.dev>
In-Reply-To: <610664@nixpkgs.nixlore.dev>
References: <610664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610664/commits/be0c2e61401d0af52f726bb8fe262598ca6dc20c
X-GitHub-Login: thomasPeelmanUCLL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Copilot agent host in VS Code 1.150 ships a prebuilt
`copilot-runtime` executable that needs OpenSSL 3, but unlike
`runtime.node` it is not covered by the existing patchelf fix.
Prefix the wrapper's LD_LIBRARY_PATH with OpenSSL so the Copilot
runtime can find libssl.so.3 and libcrypto.so.3.

Resolves #602843.
---
 pkgs/applications/editors/vscode/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 5a146e4ceac7..b758463cdb8e 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -403,7 +403,7 @@ stdenv.mkDerivation (
           ${
             # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
             lib.optionalString stdenv.hostPlatform.isLinux
-              "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}"
+              "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu (lib.getLib openssl) ]}"
           }
         --prefix PATH : ${
           lib.makeBinPath (
