From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.rx: 1.6 -> 3.0.1
Date: Tue, 15 Oct 2019 05:02:27 +0000
Message-ID: <71166.patch.da472273e8bc@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166/commits/da472273e8bc09252b44d7cd8b3b0f77c2fd4e55
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rx version 1.6 is incompatible with Rx version 3.x. I want to add a
package which depends on Rx version 3.x (twitch-python). Upgrade Rx
to version 3.0.1.

From what I can tell, no packages use Rx version 1.6, so this commit
shouldn't break any existing builds (aside from possibly Rx itself).
---
 .../development/python-modules/rx/default.nix | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/rx/default.nix b/pkgs/development/python-modules/rx/default.nix
index fd57a8013c1f..ef65439df748 100644
--- a/pkgs/development/python-modules/rx/default.nix
+++ b/pkgs/development/python-modules/rx/default.nix
@@ -1,28 +1,34 @@
-{ lib, fetchFromGitHub, buildPythonPackage, nose }:
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytest
+, pytest-asyncio
+, pythonOlder
+}:
 
 buildPythonPackage rec {
-  pname = "rx";
-  version = "1.6.1";
+  pname = "Rx";
+  version = "3.0.1";
+
+  disabled = pythonOlder "3.6";
 
   # There are no tests on the pypi source
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "rxpy";
-    rev = version;
-    sha256 = "14bca67a26clzcf2abz2yb8g9lfxffjs2l236dp966sp0lfbpsn5";
+    rev = "v${version}";
+    sha256 = "15flv8vdd8j1v58m3bhlnvmi1hfj2vz0ir6vk7z4wq613hyrx7ix";
   };
 
-  checkInputs = [ nose ];
+  checkInputs = [ pytest pytest-asyncio ];
 
   # Some tests are nondeterministic. (`grep sleep -r tests`)
-  # test_timeout_schedule_action_cancel: https://hydra.nixos.org/build/74954646
-  # test_new_thread_scheduler_timeout: https://hydra.nixos.org/build/74949851
   doCheck = false;
 
   meta = {
-    homepage = "https://github.com/ReactiveX/RxPY";
+    homepage = "https://rxpy.rtfd.io";
     description = "Reactive Extensions for Python";
     maintainers = with lib.maintainers; [ thanegill ];
-    license = lib.licenses.asl20;
+    license = lib.licenses.mit;
   };
 }
