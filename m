From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/88] nixos/storage: Generate UUID for each device spec
Date: Sun, 25 Dec 2016 06:11:03 +0000
Message-ID: <21403.patch.c4698167e12c@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/c4698167e12c5bf8c8d201dc0d2c4b25dcfcaede
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to have deterministic UUIDs for every device specification in
order to avoid the need to manually set labels all over the place.

Of course, we could internally set labels instead of precomputing UUIDs,
but labels have different length restrictions for every file system (for
example XFS has a maximum of 12 bytes, for ext4 it's 16 bytes). In
addition to that we remove the ability for people to set their own
labels during runtime.

The UUIDs generated here are based on version 5:

https://tools.ietf.org/html/rfc4122#section-4.1.3

Our variant deviates from this a bit in that we use string concatenation
to build up the input for the SHA1 hash instead of binaries. The results
however are pretty much the same and in our part the most important
aspect is determinism rather than having a truly unique value across the
whole planet.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 42 ++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 23076f646950..910945cc3f5b 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -32,6 +32,46 @@ let
     };
   };
 
+  genericOptions = deviceSpec: { name, ... }: {
+    options.uuid = mkOption {
+      internal = true;
+      description = ''
+        The UUID of this device specification used for device formats, such as
+        file systems and other containers.
+
+        This is a generated value and shouldn't be set outside of this module.
+        It identifies the same device from within nixpart and from within a
+        NixOS system for mounting.
+
+        By default, every file system gets a random UUID, but we need to have
+        this deterministic so that we always get the same UUID for the same
+        device specification. So we hash the full device specification (eg.
+        <literal>partition.foo</literal>) along with a
+        <literal>nixpart</literal> namespace with sha1 and truncate it to 128
+        bits, similar to version 5 of the UUID specification:
+
+        <link xlink:href="https://tools.ietf.org/html/rfc4122#section-4.1.3"/>
+
+        Note that instead of a binary namespace ID, we simply use string
+        concatenation in the form of
+        <literal>[namespace]:[spectype].[specname]</literal>, so for example the
+        device specification of <literal>partition.foo</literal> gets a hash
+        from <literal>nixpart:partition.foo</literal>.
+      '';
+    };
+    config.uuid = let
+      inherit (builtins) hashString substring;
+      baseHash = hashString "sha1" "nixpart:${deviceSpec.name}.${name}";
+      splitted = [
+        (substring 0 8 baseHash)
+        (substring 8 4 baseHash)
+        (substring 12 4 baseHash)
+        (substring 16 4 baseHash)
+        (substring 20 12 baseHash)
+      ];
+    in lib.concatStringsSep "-" splitted;
+  };
+
   orderableOptions = deviceSpec: {
     options.before = mkOption {
       type = types.listOf (storageLib.types.deviceSpec [ deviceSpec.name ]);
@@ -199,7 +239,7 @@ in
       orderable = attrs.orderable or false;
       resizable = attrs.resizable or false;
     in types.attrsOf (types.submodule {
-      imports = lib.singleton attrs.options
+      imports = [ attrs.options (genericOptions deviceSpec) ]
              ++ lib.optional orderable (orderableOptions deviceSpec)
              ++ lib.optional resizable (resizableOptions deviceSpec);
     });
