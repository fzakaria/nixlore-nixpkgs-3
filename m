From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/88] nixos/storage/lib: Propagate devspec's config
Date: Sun, 25 Dec 2016 06:11:06 +0000
Message-ID: <21403.patch.2b0095599c64@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/2b0095599c649433d1d80e42c5a540af53c0df50
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handy if we want to look up configuration options for a specific
device specification, so with only the internal representation of a
devspec we can simply say devspec.uuid to get a generated UUID.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/lib.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/storage/lib.nix b/nixos/modules/tasks/storage/lib.nix
index e3c3f4a6a35b..c39b3ffb1a18 100644
--- a/nixos/modules/tasks/storage/lib.nix
+++ b/nixos/modules/tasks/storage/lib.nix
@@ -89,9 +89,13 @@ let
    */
   decodeSpec = spec: let
     typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
-  in if typeAndName == null then null else {
+  in if typeAndName == null then null else rec {
     type = lib.head typeAndName;
     name = lib.last typeAndName;
+    # The configuration entry for the storage spec. Note that we don't need to
+    # check whether ${type} and ${name} exist, because they're already checked
+    # in assertSpec.
+    config = cfg.${type}.${name};
   };
 
   /* Validate the device specification and return true if it's valid or false if
