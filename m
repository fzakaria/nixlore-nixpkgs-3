From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellng: Make haskell-zeromq4 pick up the correct zeromq nix package.
Date: Tue, 13 Jan 2015 18:38:01 +0000
Message-ID: <5747.patch.123039c22eb7@nixpkgs.nixlore.dev>
In-Reply-To: <5747@nixpkgs.nixlore.dev>
References: <5747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5747/commits/123039c22eb7f67d55b24842fbb23a27a0d35647
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fc2fd874dd9d..839c17191ac3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -40,6 +40,10 @@ self: super: {
 
   safecopy = dontCheck super.safecopy;
 
+  zeromq4-haskell = super.zeromq4-haskell.override {
+       zeromq = pkgs.zeromq4;
+  };
+
   # "curl" means pkgs.curl
   git-annex = super.git-annex.override { inherit (pkgs) git rsync gnupg1 curl lsof openssh which bup perl wget; };
 
