From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilipod: enable structuredAttrs
Date: Tue, 22 Dec 2026 02:41:22 +0000
Message-ID: <605823.patch.579f6794fd8c@nixpkgs.nixlore.dev>
In-Reply-To: <605823@nixpkgs.nixlore.dev>
References: <605823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605823/commits/579f6794fd8cf7f49ef53d6fa4a50f519e16bb34
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilipod/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lilipod/package.nix b/pkgs/by-name/li/lilipod/package.nix
index 9d26c94d7bda..f1bbaf19ca47 100644
--- a/pkgs/by-name/li/lilipod/package.nix
+++ b/pkgs/by-name/li/lilipod/package.nix
@@ -45,6 +45,8 @@ buildGoModule rec {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Very simple (as in few features) container and image manager";
     longDescription = ''
