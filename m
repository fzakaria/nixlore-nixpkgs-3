From: "Francois-Rene Rideau" <fare@tunes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinetd: add support for internal services
Date: Sat, 23 Sep 2017 14:19:20 +0000
Message-ID: <29699.patch.aa86a8a126fe@nixpkgs.nixlore.dev>
In-Reply-To: <29699@nixpkgs.nixlore.dev>
References: <29699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29699/commits/aa86a8a126fe8bf0aaa6baf32558610447ceb562
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xinetd.nix | 153 +++++++++++++++++++
 1 file changed, 153 insertions(+)

diff --git a/nixos/modules/services/networking/xinetd.nix b/nixos/modules/services/networking/xinetd.nix
index 002245027804..2943f452dc60 100644
--- a/nixos/modules/services/networking/xinetd.nix
+++ b/nixos/modules/services/networking/xinetd.nix
@@ -16,6 +16,7 @@ let
         ${cfg.extraDefaults}
       }
 
+      ${concatMapStrings makeInternalService cfg.internalServices}
       ${concatMapStrings makeService cfg.services}
     '';
 
@@ -36,6 +37,148 @@ let
       }
     '';
 
+  internalServices = {
+    echo = ''
+# description: An xinetd internal service which echo's characters back to
+# clients.
+# This is the tcp version.
+service echo
+{
+	disable		= no
+	type		= INTERNAL
+	id		= echo-stream
+	socket_type	= stream
+	protocol	= tcp
+	user		= root
+	wait		= no
+}
+# This is the udp version.
+service echo
+{
+	disable		= no
+	type		= INTERNAL
+	id		= echo-dgram
+	socket_type	= dgram
+	protocol	= udp
+	user		= root
+	wait		= yes
+}
+    '';
+    chargen = ''
+# description: An xinetd internal service which generate characters.  The
+# xinetd internal service which continuously generates characters until the
+# connection is dropped.  The characters look something like this:
+# !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefg
+# This is the tcp version.
+service chargen
+{
+	disable		= no
+	type		= INTERNAL
+	id		= chargen-stream
+	socket_type	= stream
+	protocol	= tcp
+	user		= root
+	wait		= no
+}
+
+# This is the udp version.
+service chargen
+{
+	disable		= no
+	type		= INTERNAL
+	id		= chargen-dgram
+	socket_type	= dgram
+	protocol	= udp
+	user		= root
+	wait		= yes
+}
+    '';
+    discard = ''
+# description: An RFC 863 discard server.
+# This is the tcp version.
+service discard
+{
+	disable		= no
+	type		= INTERNAL
+	id		= discard-stream
+	socket_type	= stream
+	protocol	= tcp
+	user		= root
+	wait		= no
+}
+
+# This is the udp version.
+service discard
+{
+	disable		= no
+	type		= INTERNAL
+	id		= discard-dgram
+	socket_type	= dgram
+	protocol	= udp
+	user		= root
+	wait		= yes
+}
+    '';
+    daytime = ''
+# description: An internal xinetd service which gets the current system time
+# then prints it out in a format like this: "Wed Nov 13 22:30:27 EST 2002".
+# This is the tcp version.
+service daytime
+{
+	disable		= no
+	type		= INTERNAL
+	id		= daytime-stream
+	socket_type	= stream
+	protocol	= tcp
+	user		= root
+	wait		= no
+}
+
+# This is the udp version.
+service daytime
+{
+	disable		= no
+	type		= INTERNAL
+	id		= daytime-dgram
+	socket_type	= dgram
+	protocol	= udp
+	user		= root
+	wait		= yes
+}
+    '';
+    time = ''
+# description: An RFC 868 time server. This protocol provides a
+# site-independent, machine readable date and time. The Time service sends back
+# to the originating source the time in seconds since midnight on January first
+# 1900.
+# This is the tcp version.
+service time
+{
+	disable		= no
+	type		= INTERNAL
+	id		= time-stream
+	socket_type	= stream
+	protocol	= tcp
+	user		= root
+	wait		= no
+}
+
+# This is the udp version.
+service time
+{
+	disable		= no
+	type		= INTERNAL
+	id		= time-dgram
+	socket_type	= dgram
+	protocol	= udp
+	user		= root
+	wait		= yes
+}
+    '';
+      };
+
+  makeInternalService = srv: internalServices.${srv} ;
+
 in
 
 {
@@ -59,6 +202,16 @@ in
       '';
     };
 
+    services.xinetd.internalServices = mkOption {
+      default = [];
+      description = ''
+        A list of internal services provided by xinetd. Example:
+        ["echo" "chargen" "discard" "daytime" "time"]
+      '';
+
+      type = with types; listOf str;
+    };
+
     services.xinetd.services = mkOption {
       default = [];
       description = ''
