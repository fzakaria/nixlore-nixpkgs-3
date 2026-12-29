From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.Rhdf5lib: match hdf5 API version
Date: Tue, 29 Dec 2026 21:11:27 +0000
Message-ID: <609123.patch.c3a8530b0ed3@nixpkgs.nixlore.dev>
In-Reply-To: <609123@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123/commits/c3a8530b0ed3b13e33827f49376b34b7980c1bb9
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5fa7793aa973..5c79d1d0e51b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2579,6 +2579,7 @@ let
       let
         hdf5 = pkgs.hdf5.override {
           ros3Support = true;
+          apiVersion = "v114";
         };
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
