From: "Agent" <max.blomstervall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: allow local networking in the darwin sandbox
Date: Fri, 25 Dec 2026 14:32:42 +0000
Message-ID: <607238.patch.7afefba50a47@nixpkgs.nixlore.dev>
In-Reply-To: <607238@nixpkgs.nixlore.dev>
References: <607238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607238/commits/7afefba50a47ef0fa659ee7063d1daa15a50eb20
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite binds loopback sockets (kanban-server TestServer,
kanban-backend-http stub servers), which sandbox-exec denies with
EPERM, failing checkPhase on sandboxed aarch64-darwin builders
(nixpkgs-review runners). __darwinAllowLocalNetworking permits
loopback under the darwin sandbox, the same escape hatch hundreds
of other packages use.

Assisted-by: Pi (qwen4:35b-a3b)
---
 pkgs/by-name/ka/kanban/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 715479eac2c5..0436293fb3bc 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -25,6 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.GIT_COMMIT_HASH = finalAttrs.src.rev;
 
   cargoHash = "sha256-hiVIgX/GNGsXoCrDECnML0EDCTHu9zKaGFduwT/20uY=";
+  __darwinAllowLocalNetworking = true;
 
   passthru.updateScript = nix-update-script { };
 
