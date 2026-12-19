From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] nixos/test-driver: remove deprecated shell_interact
Date: Sat, 19 Dec 2026 12:59:57 +0000
Message-ID: <604641.patch.7e7553635e0e@nixpkgs.nixlore.dev>
In-Reply-To: <604641@nixpkgs.nixlore.dev>
References: <604641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604641/commits/7e7553635e0e9faad0dc7490f004f6290c55ba31
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125957.LKNaT_m_9JFpuwr8d255Ky8iSKD4qYsr9g_inURcnlY@z>

As mentioned in https://github.com/NixOS/nixpkgs/pull/535097, I believe
this should go after 26.11 which is now.
---
 ...nning-nixos-tests-interactively.section.md | 38 -------------------
 nixos/doc/manual/redirects.json               |  6 +--
 .../manual/release-notes/rl-2705.section.md   |  2 +
 .../src/test_driver/machine/__init__.py       | 24 ------------
 4 files changed, 4 insertions(+), 66 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 7dc6a6ce7a19..aaa2e8a17a80 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -67,44 +67,6 @@ $ sudo --preserve-env=WAYLAND_DISPLAY,XDG_RUNTIME_DIR \
 If neither `DISPLAY` nor `WAYLAND_DISPLAY` is set, the driver skips the viewer.
 Ordinary test runs do not start a VNC server or viewer.
 
-## Shell access to VMs in interactive mode {#sec-nixos-test-shell-access}
-
-::: {.warning}
-Using `shell_interact()` is deprecated. Use the
-[interactive SSH backdoor](#sec-nixos-test-ssh-access) instead.
-:::
-
-The function `<yourmachine>.shell_interact()` grants access to a shell running
-inside a virtual machine. To use it, replace `<yourmachine>` with the name of a
-virtual machine defined in the test, for example: `machine.shell_interact()`.
-Keep in mind that this shell may not display everything correctly as it is
-running within an interactive Python REPL, and logging output from the virtual
-machine may overwrite input and output from the guest shell:
-
-```py
->>> machine.shell_interact()
-machine: Terminal is ready (there is no initial prompt):
-$ hostname
-machine
-```
-
-As an alternative, you can proxy the guest shell to a local TCP server by first
-starting a TCP server in a terminal using the command:
-
-```ShellSession
-$ socat 'READLINE,PROMPT=$ ' tcp-listen:4444,reuseaddr
-```
-
-In the terminal where the test driver is running, connect to this server by
-using:
-
-```py
->>> machine.shell_interact("tcp:127.0.0.1:4444")
-```
-
-Once the connection is established, you can enter commands in the socat terminal
-where socat is running.
-
 ## SSH Access for test VMs {#sec-nixos-test-ssh-access}
 
 An SSH-based backdoor to log into machines can be enabled with
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..2cd852b0934a 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2542,11 +2542,9 @@
   "sec-nixos-test-interactive-graphical": [
     "index.html#sec-nixos-test-interactive-graphical"
   ],
-  "sec-nixos-test-shell-access": [
-    "index.html#sec-nixos-test-shell-access"
-  ],
   "sec-nixos-test-ssh-access": [
-    "index.html#sec-nixos-test-ssh-access"
+    "index.html#sec-nixos-test-ssh-access",
+    "index.html#sec-nixos-test-shell-access"
   ],
   "sec-nixos-test-port-forwarding": [
     "index.html#sec-nixos-test-port-forwarding"
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..27aaf0d5cad3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -74,6 +74,8 @@
   `PLAYWRIGHT_DRIVER_URL` requests stealth and ad blocking, and no longer passes `--disable-web-security`.
   If you override `virtualisation.oci-containers.containers.changedetection-io-playwright.image` or its `environment`, check your overrides against the [browserless 2 migration guide](https://github.com/browserless/browserless/blob/main/MIGRATION-2.0.md#docker).
 
+- `machine.shell_interact()` was removed from the NixOS test-driver. Use the [SSH backdoor instead](#sec-nixos-test-ssh-access).
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 09d1bd9bcdec..bc06669f3d4d 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1302,30 +1302,6 @@ class QemuMachine(BaseMachine):
 
         return (rc, output.decode(errors="replace"))
 
-    @warnings.deprecated("Use the SSH backdoor instead")
-    def shell_interact(self, address: str | None = None) -> None:
-        """
-        Allows you to directly interact with the guest shell. This should
-        only be used during test development, not in production tests.
-        Killing the interactive session with `Ctrl-d` or `Ctrl-c` also ends
-        the guest session.
-        """
-        self.connect()
-
-        if address is None:
-            address = "READLINE,prompt=$ "
-            self.log("Terminal is ready (there is no initial prompt):")
-
-        assert self.shell
-        try:
-            subprocess.run(
-                ["socat", address, f"FD:{self.shell.fileno()}"],
-                pass_fds=[self.shell.fileno()],
-            )
-            # allow users to cancel this command without breaking the test
-        except KeyboardInterrupt:
-            pass
-
     def console_interact(self) -> None:
         """
         Allows you to directly interact with QEMU's stdin, by forwarding
