From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchit: enable structuredAttrs
Date: Sun, 20 Dec 2026 23:47:21 +0000
Message-ID: <605264.patch.236b0a3c36fd@nixpkgs.nixlore.dev>
In-Reply-To: <605264@nixpkgs.nixlore.dev>
References: <605264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605264/commits/236b0a3c36fd271f777fb92b1fc00ec1c4fb16c0
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fe/fetchit/package.nix b/pkgs/by-name/fe/fetchit/package.nix
index 44147910ae3f..0ace8c18e60c 100644
--- a/pkgs/by-name/fe/fetchit/package.nix
+++ b/pkgs/by-name/fe/fetchit/package.nix
@@ -66,6 +66,8 @@ buildGoModule (finalAttrs: {
     done
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tool to manage the life cycle and configuration of Podman containers";
     mainProgram = "fetchit";
