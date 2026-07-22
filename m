From: "Robin Weber" <weber@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] _3code: fix sandbox execution on NixOS
Date: Wed, 22 Jul 2026 20:45:18 +0000
Message-ID: <544676.patch.cdcdbe13503d@nixpkgs.nixlore.dev>
In-Reply-To: <544676@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676/commits/cdcdbe13503df34256cda1167108a1e2f37bfe06
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204518.8F0MMfD5A-fXdoFAFgVsu-ZrKQ5ziIEJOtGM-wUh5MY@z>

Sandwall's Linux baseline omits the Nix store. Its confined processes
cannot load Nix-store programs and libraries, so 3code's startup probe
fails and shell actions fall back to unconfined execution.

Add the configured Nix store to 3code's read-only sandbox paths while
preserving the upstream library revisions. This grants read/execute
access without granting writes outside the configured writable paths.

Add a NixOS VM regression test for the startup probe, allowed shell
writes, and denied writes outside the sandbox. The test and the
sandboxed x86_64-linux build pass; both Linux architectures evaluate.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/_3/_3code/package.nix      | 10 +++++++++
 pkgs/by-name/_3/_3code/sandbox-test.nix | 29 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/_3/_3code/sandbox-test.nix

diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
index 0f007e837885..81962fa307c4 100644
--- a/pkgs/by-name/_3/_3code/package.nix
+++ b/pkgs/by-name/_3/_3code/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   makeWrapper,
   openssl,
+  testers,
   versionCheckHook,
 }:
 
@@ -30,6 +31,11 @@ buildNimPackage (finalAttrs: {
     # buildNimPackage only reads `bin`; upstream uses `namedBin` to install `3code`.
     substituteInPlace threecode.nimble \
       --replace-fail 'namedBin["threecode"] = "3code"' 'bin = @["threecode"]'
+
+    # Sandboxed commands need read/execute access to Nix-store binaries and libraries.
+    substituteInPlace src/threecode/box.nim \
+      --replace-fail 'var readonly = a.readOnly' \
+        'var readonly = a.readOnly & @["${builtins.storeDir}"]'
   '';
 
   nimFlags = [
@@ -48,6 +54,10 @@ buildNimPackage (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "--version";
 
+  passthru.tests.sandbox = testers.runNixOSTest (
+    import ./sandbox-test.nix { package = finalAttrs.finalPackage; }
+  );
+
   meta = {
     description = "Economical coding agent for OpenAI-compatible endpoints";
     homepage = "https://3code.capocasa.dev";
diff --git a/pkgs/by-name/_3/_3code/sandbox-test.nix b/pkgs/by-name/_3/_3code/sandbox-test.nix
new file mode 100644
index 000000000000..cc1f9e68bc42
--- /dev/null
+++ b/pkgs/by-name/_3/_3code/sandbox-test.nix
@@ -0,0 +1,29 @@
+{ package }:
+{
+  name = "3code-sandbox";
+
+  nodes.machine.environment.systemPackages = [ package ];
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("mkdir -p /tmp/3code-allowed /tmp/3code-forbidden")
+    machine.succeed("touch /tmp/3code-forbidden/writable-before-sandbox")
+
+    with subtest("startup probe can execute Nix-store programs"):
+        machine.succeed("3code sandbox restrict /tmp/3code-allowed -- true")
+
+    with subtest("sandboxed shell can write inside the allowed directory"):
+        machine.succeed(
+            "3code sandbox restrict /tmp/3code-allowed -- /bin/sh -c "
+            "'printf allowed > /tmp/3code-allowed/written'"
+        )
+        assert machine.succeed("cat /tmp/3code-allowed/written").strip() == "allowed"
+
+    with subtest("sandboxed shell cannot write outside the allowed directory"):
+        machine.fail(
+            "3code sandbox restrict /tmp/3code-allowed -- /bin/sh -c "
+            "'printf forbidden > /tmp/3code-forbidden/blocked'"
+        )
+        machine.succeed("test ! -e /tmp/3code-forbidden/blocked")
+  '';
+}
