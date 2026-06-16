From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-workhorse: remove erroned attribute
Date: Tue, 16 Jun 2026 19:05:49 +0000
Message-ID: <532418.patch.c0500b06a434@nixpkgs.nixlore.dev>
In-Reply-To: <532418@nixpkgs.nixlore.dev>
References: <532418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532418/commits/c0500b06a43419411fb58bba4dc5edac150200f4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 1a8eaec9aeb0..317808cd31ed 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -26,7 +26,6 @@ buildGoModule (finalAttrs: {
   buildInputs = [ git ];
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
   doCheck = false;
-  prodyVendor = true;
 
   meta = {
     homepage = "http://www.gitlab.com/";
