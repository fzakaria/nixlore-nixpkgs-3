From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent: 4.3.0 -> 4.22.0
Date: Tue, 20 Oct 2026 14:49:32 +0000
Message-ID: <576436.patch.b9a70d08bc02@nixpkgs.nixlore.dev>
In-Reply-To: <576436@nixpkgs.nixlore.dev>
References: <576436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576436/commits/b9a70d08bc0230cb60747b393a4505f77d486f3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
index 29785a8d7834..f203c4c2d3ef 100644
--- a/pkgs/by-name/bu/buildkite-agent/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent/package.nix
@@ -14,16 +14,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "buildkite-agent";
-  version = "4.3.0";
+  version = "4.22.0";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oM3iBNlXouXcBFBgk0Xv+zgedY2yjwQb99NxBmCdRLI=";
+    hash = "sha256-yW9jL/B2ZLYUZ/Dldq28PnjTaexJj5NZ+3fm3K84qQc=";
   };
 
-  vendorHash = "sha256-iZxK9wXF0BC8Yr6Nvcvznugt1i0pAZ8hxNud29IoLLI=";
+  vendorHash = "sha256-p3AehSToiGLOKo5i/FgCSyxGLpAcfWwxCC62z7Ykz+Q=";
 
   postPatch = ''
     substituteInPlace clicommand/agent_start.go --replace /bin/bash ${bash}/bin/bash
