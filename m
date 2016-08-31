From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/59] running test manual: update with nix-run-test
Date: Wed, 31 Aug 2016 05:14:47 +0000
Message-ID: <18142.patch.b4e036bdb05a@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/b4e036bdb05a41826a3950eedd21fe86728e70d1
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/running-nixos-tests-interactively.xml    | 4 ++--
 nixos/doc/manual/development/running-nixos-tests.xml     | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
index e47490777815..6bb67e4d1c8a 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.xml
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
@@ -9,7 +9,7 @@
 particularly useful when developing or debugging a test:
 
 <screen>
-$ nix-build nixos/tests/login.nix -A driver
+$ nix-run-test --interactive nixos/tests/login.nix
 $ ./result/bin/nixos-test-driver
 starting VDE switch for network 1
 &gt;
@@ -31,7 +31,7 @@ test (e.g. to debug the test script).</para>
 <para>To just start and experiment with the VMs, run:
 
 <screen>
-$ nix-build nixos/tests/login.nix -A driver
+$ nix-run-test --interactive nixos/tests/login.nix
 $ ./result/bin/nixos-run-vms
 </screen>
 
diff --git a/nixos/doc/manual/development/running-nixos-tests.xml b/nixos/doc/manual/development/running-nixos-tests.xml
index 908c0a66a32d..20e2e5596ad2 100644
--- a/nixos/doc/manual/development/running-nixos-tests.xml
+++ b/nixos/doc/manual/development/running-nixos-tests.xml
@@ -6,20 +6,21 @@
 
 <title>Running Tests</title>
 
-<para>You can run tests using <command>nix-build</command>. For
-example, to run the test <filename
+<para>You can run tests using <command>nix-run-test</command>.
+<command>nix-run-test</command> is available in nixpkgs.
+For example, to run the test <filename
 xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/login.nix">login.nix</filename>,
 you just do:
 
 <screen>
-$ nix-build '&lt;nixpkgs/nixos/tests/login.nix>'
+$ nix-run-test '&lt;nixpkgs/nixos/tests/login.nix>'
 </screen>
 
 or, if you don’t want to rely on <envar>NIX_PATH</envar>:
 
 <screen>
 $ cd /my/nixpkgs/nixos/tests
-$ nix-build login.nix
+$ nix-run-test login.nix
 …
 running the VM test script
 machine: QEMU running (pid 8841)
