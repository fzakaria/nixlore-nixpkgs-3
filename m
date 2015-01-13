From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellng: disable safecopy's broken tests.
Date: Tue, 13 Jan 2015 18:38:00 +0000
Message-ID: <5747.patch.381ba6b22f7a@nixpkgs.nixlore.dev>
In-Reply-To: <5747@nixpkgs.nixlore.dev>
References: <5747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5747/commits/381ba6b22f7a947c382ed7b60361ed98a0c61ee1
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3be34a38bbf7..fc2fd874dd9d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -38,6 +38,8 @@ self: super: {
   # release: bumped language-ecmascript's limit in git already.
   elm-compiler = doJailbreak super.elm-compiler;
 
+  safecopy = dontCheck super.safecopy;
+
   # "curl" means pkgs.curl
   git-annex = super.git-annex.override { inherit (pkgs) git rsync gnupg1 curl lsof openssh which bup perl wget; };
 
