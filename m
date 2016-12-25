From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/88] nixos/storage: Add documentation to storage.disk
Date: Sun, 25 Dec 2016 06:10:47 +0000
Message-ID: <21403.patch.04dad9e5d284@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/04dad9e5d2848487642bfcfd7fa26a3ba8cb3c89
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only had short descriptions for the options defined via deviceTypes
and thus we now also have a doc attribute that specifies a longer
description of the option.

This is needed in order for the user to know what's the default matching
method in case no particular matcher is specified.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 5c3f47a66bab..44ae01d2ce70 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -126,6 +126,11 @@ let
       description = "disk";
       isContainer = true;
       options = import ./disk.nix;
+      doc = ''
+        If no <option>match.*</option> options are set,
+        <option>match.name</option> is used with the attribute name set in
+        <option>storage.disk.$name</option>.
+      '';
     };
     partition = {
       description = "disk partition";
@@ -174,7 +179,8 @@ in
              ++ lib.optional resizable (resizableOptions deviceSpec);
     });
     default = {};
-    description = "Storage configuration for a ${attrs.description}.";
+    description = "Storage configuration for a ${attrs.description}."
+                + lib.optionalString (attrs ? doc) "\n\n${attrs.doc}";
   }) deviceTypes;
 
   options.fileSystems = mkOption {
