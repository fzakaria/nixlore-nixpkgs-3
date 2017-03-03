From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pebble-sdk: Add exec-phonesim.patch
Date: Fri, 03 Mar 2017 14:19:15 +0000
Message-ID: <23445.patch.61ca0f1390c9@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445/commits/61ca0f1390c9759362d474d371372740ad159dc4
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
