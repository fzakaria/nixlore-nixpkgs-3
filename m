From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] closureInfo: enable strictDeps
Date: Thu, 31 Dec 2026 04:00:00 +0000
Message-ID: <609704.patch.7b65d619d119@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/7b65d619d119e8517e5703df7b3e432de50a0334
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/closure-info.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index c255d2feaf13..2c676ba14ccb 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -55,6 +55,8 @@ stdenvNoCC.mkDerivation {
     jq
   ];
 
+  strictDeps = true;
+
   empty = rootPaths == [ ];
 
   buildCommand = ''
