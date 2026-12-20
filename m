From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: enable structuredAttrs
Date: Sun, 20 Dec 2026 23:45:17 +0000
Message-ID: <605262.patch.88da4e4a6472@nixpkgs.nixlore.dev>
In-Reply-To: <605262@nixpkgs.nixlore.dev>
References: <605262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605262/commits/88da4e4a6472672726f8fd0e688c10e96e945d4a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authelia/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/authelia/package.nix b/pkgs/by-name/au/authelia/package.nix
index a4f95f0a5729..55b8b88b624f 100644
--- a/pkgs/by-name/au/authelia/package.nix
+++ b/pkgs/by-name/au/authelia/package.nix
@@ -96,6 +96,8 @@ buildGoModule (finalAttrs: {
     tests = { inherit (nixosTests) authelia; };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.authelia.com/";
     changelog = "https://github.com/authelia/authelia/releases/tag/v${finalAttrs.version}";
