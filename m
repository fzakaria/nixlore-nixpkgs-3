From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Use submodule for networking.hosts entries
Date: Mon, 31 Jul 2017 16:37:01 +0000
Message-ID: <27804.patch.101a8d1c4419@nixpkgs.nixlore.dev>
In-Reply-To: <27804@nixpkgs.nixlore.dev>
References: <27804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27804/commits/101a8d1c441919d7f998f1562b0c4b709a9b5e52
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order of the hosts does matter here, so instead of passing a list,
we can now also use an attribute set of "canonical" and "aliases"
options to specify what we exactly want.

I'm coercing the old form of specifying host entries (a plain list) to
the new form, although this is probably a bad idea, because we have no
real control over the canonical name and while it might be convenient to
just say 'networking.hosts."1.2.3.4" = [ "host1" "host2" ]' it doesn't
really merge well if "1.2.3.4" is already defined somewhere else.

So I'm not really sure whether we want to remove the list variant or use
a custom merging function to merge values into aliases if there's
another definition with a canonical hostname and use the first item if
there's no such definition.

Using such a merging function would probably confuse the hell out of our
users, so we might want to drop it soon.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/config/networking.nix | 50 +++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 448a6b9f591d..f7e90313a7bf 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -14,6 +14,26 @@ let
   resolvconfOptions = cfg.resolvconfOptions
     ++ optional cfg.dnsSingleRequest "single-request"
     ++ optional cfg.dnsExtensionMechanism "edns0";
+
+  hostSubmodule.options = {
+    canonical = mkOption {
+      type = types.str;
+      example = "example.org";
+      description = ''
+        The canonical hostname to use for a given IP address.
+      '';
+    };
+
+    aliases = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "foo.example.org" "bar.example.org" ];
+      description = ''
+        A list of aliases for the <option>canonical</option> hostname.
+      '';
+    };
+  };
+
 in
 
 {
@@ -21,16 +41,30 @@ in
   options = {
 
     networking.hosts = lib.mkOption {
-      type = types.attrsOf ( types.listOf types.str );
+      type = let
+        coerceHost = hosts: if hosts == [] then {} else {
+          canonical = head hosts;
+          aliases = tail hosts;
+        };
+        coercedType = types.listOf types.str;
+        finalType = types.submodule hostSubmodule;
+        hostType = types.coercedTo coercedType coerceHost finalType;
+      in types.attrsOf hostType;
       default = {};
       example = literalExample ''
         {
-          "127.0.0.1" = [ "foo.bar.baz" ];
-          "192.168.0.2" = [ "fileserver.local" "nameserver.local" ];
-        };
+          "127.0.0.1".canonical = "foo.bar.baz";
+          "192.168.0.2".canonical = "fileserver.local";
+          "192.168.0.2".aliases = [ "nameserver.local" ];
+        }
       '';
       description = ''
         Locally defined maps of hostnames to IP addresses.
+
+        The values can be either a list in which case the first item will be
+        the canonical hostname and the following items are aliases or it can be
+        an attribute set that directly passes <option>canonical</option> and a
+        list of <option>aliases</options>.
       '';
     };
 
@@ -191,9 +225,9 @@ in
   config = {
 
     networking.hosts = {
-      "127.0.0.1" = [ "localhost" ];
+      "127.0.0.1".canonical = "localhost";
     } // optionalAttrs cfg.enableIPv6 {
-      "::1" = [ "localhost" ];
+      "::1".canonical = "localhost";
     };
 
 
@@ -209,7 +243,9 @@ in
 
         # /etc/hosts: Hostname-to-IP mappings.
         "hosts".text = let
-          mkEntry = ip: hosts: "${ip} ${concatStringsSep " " hosts}";
+          mkEntry = ip: attrs: let
+            entry = [ ip attrs.canonical ] ++ attrs.aliases;
+          in concatStringsSep " " entry;
         in ''
           ${concatStringsSep "\n" (mapAttrsToList mkEntry cfg.hosts)}
           ${cfg.extraHosts}
