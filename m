From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] pebble-sdk: Add exec-phonesim.patch
Date: Sat, 17 Feb 2018 20:26:12 +0000
Message-ID: <35083.patch.b1ad928687d6@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/b1ad928687d6f888a67b6325eabbedd68bfacc2c
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught by travis-ci; nicely done!
---
 pkgs/development/mobile/pebblesdk/exec-phonesim.patch | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/development/mobile/pebblesdk/exec-phonesim.patch

diff --git a/pkgs/development/mobile/pebblesdk/exec-phonesim.patch b/pkgs/development/mobile/pebblesdk/exec-phonesim.patch
new file mode 100644
index 000000000000..3a22a7840801
--- /dev/null
+++ b/pkgs/development/mobile/pebblesdk/exec-phonesim.patch
@@ -0,0 +1,11 @@
+diff -purN p1qqihlhddcrqqf33024j2bz3lk3drdd-pebble-sdk-4.5/pebble-tool/pebble_tool/sdk/emulator.py new/pebble-tool/pebble_tool/sdk/emulator.py
+--- p1qqihlhddcrqqf33024j2bz3lk3drdd-pebble-sdk-4.5/pebble-tool/pebble_tool/sdk/emulator.py	1969-12-31 19:00:01.000000000 -0500
++++ new/pebble-tool/pebble_tool/sdk/emulator.py	2017-03-01 12:32:11.832916784 -0500
+@@ -304,7 +304,6 @@ class ManagedEmulatorTransport(Websocket
+                                    "layouts.json")
+ 
+         command = [
+-            sys.executable,
+             phonesim_bin,
+             "--qemu", "localhost:{}".format(self.qemu_port),
+             "--port", str(self.pypkjs_port),
