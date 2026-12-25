From: "madashti23" <madashti23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rewuu-cli: enable structuredAttrs and fix formatting
Date: Fri, 25 Dec 2026 21:00:50 +0000
Message-ID: <607395.patch.7b94bf94284d@nixpkgs.nixlore.dev>
In-Reply-To: <607395@nixpkgs.nixlore.dev>
References: <607395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607395/commits/7b94bf94284d27ef9161b6319fe8c0a1cd1b139d
X-GitHub-Login: madashti23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenClaw (model: opencode-go/deepseek-v4.1-flash)
---
 pkgs/by-name/re/rewuu-cli/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rewuu-cli/package.nix b/pkgs/by-name/re/rewuu-cli/package.nix
index ae721320dca5..9fc89b66fd95 100644
--- a/pkgs/by-name/re/rewuu-cli/package.nix
+++ b/pkgs/by-name/re/rewuu-cli/package.nix
@@ -18,6 +18,8 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-bEWgI2z8PAQePvyzXdK5tp/jCPHTCcmIYIsmBHEcdWY=";
   };
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   strictDeps = true;
@@ -29,7 +31,12 @@ stdenvNoCC.mkDerivation {
 
     install -Dm755 bin/rewuu $out/bin/rewuu
     wrapProgram $out/bin/rewuu \
-      --prefix PATH : ${lib.makeBinPath [ curl jq ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          curl
+          jq
+        ]
+      }
 
     runHook postInstall
   '';
