From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/60] nixos/taskserver: Improve module options
Date: Tue, 05 Apr 2016 17:20:08 +0000
Message-ID: <14476.patch.6d38a59c2d87@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/6d38a59c2d87dfdb8a80d38d5f74b3c692c1ce3b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The descriptions for the options previously seem to be from the
taskdrc(5) manual page. So in cases where they didn't make sense for us
I changed the wording a bit (for example for client.deny we don't have a
"comma-separated list".

Also, I've reordered things a bit for consistency (type, default,
example and then description) and add missing types, examples and
docbook tags.

Options that are not used by default now have a null value, so that we
can generate a configuration file out of all the options defined for the
module.

The dataDir default value is now /var/lib/taskserver, because it doesn't
make sense to put just yet another empty subdirectory in it and "data"
doesn't quite make sense anyway, because it also contains the
configuration file as well.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver.nix | 110 ++++++++++++---------
 1 file changed, 63 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index 73d9ef567f45..3be547863e5d 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -9,159 +9,175 @@ in {
   options = {
     services.taskserver = {
 
-      enable = mkEnableOption "Taskwarrior server.";
+      enable = mkEnableOption "the Taskwarrior server";
 
       user = mkOption {
+        type = types.str;
         default = "taskd";
-        description = "User for taskserver.";
+        description = "User for Taskserver.";
       };
 
       group = mkOption {
+        type = types.str;
         default = "taskd";
-        description = "Group for taskserver.";
+        description = "Group for Taskserver.";
       };
 
       dataDir = mkOption {
-        default = "/var/lib/taskserver/data/";
-        description = "Data directory for taskserver.";
         type = types.path;
+        default = "/var/lib/taskserver";
+        description = "Data directory for Taskserver.";
       };
 
       caCert = mkOption {
-        description = "Fully qualified path to the CA certificate. Optional.";
-        type = types.path;
+        type = types.nullOr types.path;
+        default = null;
+        description = "Fully qualified path to the CA certificate.";
       };
 
       ciphers = mkOption {
-        default = "NORMAL";
+        type = types.nullOr types.string;
+        default = null;
+        example = "NORMAL";
         description = ''
-          List of GnuTLS ciphers to use. See your
-          GnuTLS documentation for full details.
+          List of GnuTLS ciphers to use. See the GnuTLS documentation for full
+          details.
         '';
-        type = types.string;
       };
 
       confirmation = mkOption {
+        type = types.bool;
         default = true;
         description = ''
           Determines whether certain commands are confirmed.
         '';
-        type = types.bool;
       };
 
       debug = mkOption {
+        type = types.bool;
         default = false;
         description = ''
           Logs debugging information.
         '';
-        type = types.bool;
       };
 
       extensions = mkOption {
+        type = types.nullOr types.path;
+        default = null;
         description = ''
-          Fully qualified path of the Taskserver extension scripts.  Currently
-          there are none.
+          Fully qualified path of the Taskserver extension scripts.
+          Currently there are none.
         '';
-        type = types.path;
       };
 
       ipLog = mkOption {
-        default = true;
+        type = types.bool;
+        default = false;
         description = ''
           Logs the IP addresses of incoming requests.
         '';
-        type = types.bool;
       };
 
       queueSize = mkOption {
+        type = types.int;
         default = 10;
         description = ''
-          Size of the connection backlog.  See 'man listen'.
+          Size of the connection backlog, see <citerefentry>
+            <refentrytitle>listen</refentrytitle>
+            <manvolnum>2</manvolnum>
+          </citerefentry>.
         '';
-        type = types.int;
       };
 
       requestLimit = mkOption {
+        type = types.int;
         default = 1048576;
         description = ''
           Size limit of incoming requests, in bytes.
         '';
-        type = types.int;
       };
 
       client = {
 
         allow = mkOption {
-          default = [ "[Tt]ask [2-9]+" ];
+          type = types.listOf types.str;
+          default = [];
+          example = [ "[Tt]ask [2-9]+" ];
           description = ''
-             A comma-separated list of regular expressions that are matched
-             against the reported client id (such as "task 2.3.0").  The values
-             'all' or 'none' have special meaning. Overidden by any
-             'client.deny' entry.
+            A list of regular expressions that are matched against the reported
+            client id (such as <literal>task 2.3.0</literal>).
+
+            The values <literal>all</literal> or <literal>none</literal> have
+            special meaning. Overidden by any entry in the option
+            <option>services.taskserver.client.deny</option>.
           '';
-          type = types.listOf types.str;
         };
 
         cert = mkOption {
+          type = types.nullOr types.path;
+          default = null;
           description = ''
-             Fully qualified path of the client cert.  This is used by the
-             'client' command.
+            Fully qualified path of the client cert. This is used by the
+            <command>client</command> command.
           '';
-          type = types.path;
         };
 
         deny = mkOption {
-          default = [ "[Tt]ask [2-9]+" ];
+          type = types.listOf types.str;
+          default = [];
+          example = [ "[Tt]ask [2-9]+" ];
           description = ''
-            A comma-separated list of regular expressions that are matched
-            against the reported client id (such as "task 2.3.0"). The values
-            'all' or 'none' have special meaning.  Any 'client.deny' entry
-            overrides any 'client.allow' entry.
+            A list of regular expressions that are matched against the reported
+            client id (such as <literal>task 2.3.0</literal>).
+
+            The values <literal>all</literal> or <literal>none</literal> have
+            special meaning. Any entry here overrides these in
+            <option>services.taskserver.client.allow</option>.
           '';
-          type = types.listOf types.str;
         };
 
       };
 
       server = {
         host = mkOption {
+          type = types.string;
           default = "localhost";
           description = ''
             The address (IPv4, IPv6 or DNS) of the Taskserver.
           '';
-          type = types.string;
         };
 
         port = mkOption {
+          type = types.int;
           default = 53589;
           description = ''
-            Portnumber of the Taskserver.
+            Port number of the Taskserver.
           '';
-          type = types.int;
         };
 
         cert = mkOption {
+          type = types.nullOr types.path;
+          default = null;
           description = "Fully qualified path to the server certificate";
-          type = types.path;
         };
 
         crl = mkOption {
+          type = types.nullOr types.path;
+          default = null;
           description = ''
-            Fully qualified path to the server certificate
-            revocation list.
+            Fully qualified path to the server certificate revocation list.
           '';
-          type = types.path;
         };
 
         key = mkOption {
+          type = types.nullOr types.path;
+          default = null;
           description = ''
             Fully qualified path to the server key.
 
-            Note that sending the HUP signal to the Taskserver
-            causes a configuration file reload before the next
-            request is handled.
+            Note that reloading the <literal>taskserver.service</literal> causes
+            a configuration file reload before the next request is handled.
           '';
-          type = types.path;
         };
       };
     };
