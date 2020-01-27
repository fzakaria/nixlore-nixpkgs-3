From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add some comments
Date: Mon, 27 Jan 2020 22:38:51 +0000
Message-ID: <78640.patch.eba84e329ba3@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640/commits/eba84e329ba365da9c191acb85a58e21cf929b5f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/secrets.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/secrets.nix b/lib/secrets.nix
index 4dfdd4e88a7c..d06cabeee5c0 100644
--- a/lib/secrets.nix
+++ b/lib/secrets.nix
@@ -33,9 +33,12 @@ rec {
         # hosts Nix store
         if builtins.typeOf path == "path" then
           # Don't import again if the path refers to something in the store
+          # We do this so that secrets aren't stored multiple times in the store
           if hasPrefix builtins.storeDir (toString path) then
             builtins.storePath path
           # Otherwise import the path into the store
+          # We could just use string interpolation to do this, but that wouldn't
+          # work with invalid-as-derivation-name filenames
           else builtins.path {
             name = validDerivationName (baseNameOf path);
             path = path;
