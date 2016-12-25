From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/88] nixos/storage: Use bytes for plain int sizes
Date: Sun, 25 Dec 2016 06:10:32 +0000
Message-ID: <21403.patch.8c9d3192f07e@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/8c9d3192f07e2bcdf8d48197cef2343283e4d62c
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes more sense to default to plain bytes, so that we have the
lowest unit and also the principle of least astonishment because people
would usually assume if the didn't read the description of the option
that the amount is in bytes rather than some arbitrary value.

However, in terms of specifying sizes for partitioning, MiB or MB would
make more sense because it's highly unlikely that people want to have a
partition that's only a few bytes large.

Nevertheless having MiB vs. MB is probably also confusing because it's
clear whether people would assume the default based on 1024 units or
units of 1000.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index b0931bc8fa7e..d04d88e8b582 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -42,7 +42,7 @@ let
 
   sizeType = lib.mkOptionType {
     name = "size";
-    description = "\"fill\", integer in megabytes or attrset of unit -> size";
+    description = "\"fill\", integer in bytes or attrset of unit -> size";
     check = s: s == "fill" || lib.isInt s || (lib.isAttrs s && assertUnits s);
     merge = lib.mergeEqualOption;
   };
@@ -54,10 +54,11 @@ let
     size = mkOption {
       type = sizeType;
       example = { gib = 1; mb = 234; };
+      apply = s: if lib.isInt s then { b = s; } else s;
       description = ''
-        Size of the partition either as an integer in megabytes, an attribute
-        set of size units or the special string <literal>fill</iiteral> which
-        uses the remaining size of the target device.
+        Size of the partition either as an integer in bytes, an attribute set of
+        size units or the special string <literal>fill</iiteral> which uses the
+        remaining size of the target device.
 
         Allowed size units are:
         <variablelist>
