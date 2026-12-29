From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.Rhdf5lib: match hdf5 API version
Date: Tue, 29 Dec 2026 21:11:27 +0000
Message-ID: <609123.patch.589624386131@nixpkgs.nixlore.dev>
In-Reply-To: <609123@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123/commits/5896243861316c711f41dda50845b0dfdeebf7af
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 375d5bda274a..edb31d210284 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2572,6 +2572,7 @@ let
       let
         hdf5 = pkgs.hdf5.override {
           ros3Support = true;
+          apiVersion = "v114";
         };
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
