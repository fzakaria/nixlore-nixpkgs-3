From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot: enable structuredAttrs
Date: Tue, 22 Dec 2026 02:35:43 +0000
Message-ID: <605822.patch.55c94f380602@nixpkgs.nixlore.dev>
In-Reply-To: <605822@nixpkgs.nixlore.dev>
References: <605822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605822/commits/55c94f380602ad9978ea96d3270bba88c275618b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index e98af56e7b58..cf23a5bb5767 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -46,6 +46,8 @@ buildGoModule (finalAttrs: {
   # required for tests
   __darwinAllowLocalNetworking = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Open-source APM & Observability tool";
     homepage = "https://coroot.com";
