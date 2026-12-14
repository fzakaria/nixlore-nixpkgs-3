From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/49] nixos/test-driver: wake on the notify thread when a container is ready
Date: Mon, 14 Dec 2026 21:10:46 +0000
Message-ID: <602490.patch.40327c1fcfa9@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/40327c1fcfa9e09ef3cd2d4a1527fc1b047f2ed5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211046.b5qn4sy6QYZJPdB7c_BCA3WpBiCPhBso8SRt7_cDiiY@z>

Make the test driver call `notify_all` to cut wait cycles of increasing size.

Assisted-by: Claude:claude-fable-5-2
---
 .../src/test_driver/machine/__init__.py       | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 54e35c7ecf38..9108cb157f4c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1825,7 +1825,7 @@ class NspawnMachine(BaseMachine):
         self.notify_thread = None
         # State maintained by the notify-socket drainer thread (see
         # `_drain_notify_socket`). Guarded by `_notify_lock`.
-        self._notify_lock = threading.Lock()
+        self._notify_lock = threading.Condition()
         self._notify_ready = False
         self._notify_leader_pid: int | None = None
 
@@ -2011,6 +2011,7 @@ class NspawnMachine(BaseMachine):
                         self._notify_ready = True
                     if leader_pid is not None:
                         self._notify_leader_pid = leader_pid
+                    self._notify_lock.notify_all()
 
     @cached_property
     def get_systemd_process(self) -> int:
@@ -2024,22 +2025,14 @@ class NspawnMachine(BaseMachine):
 
         start_time = time.monotonic()
         last_warning = start_time
-        delay = 0.01
-        max_delay = 0.5
 
-        # Poll the socket until we have the container leader PID
+        # Wait for the notify thread to record the container leader PID
         while True:
             if self.process.poll() is not None:
                 raise MachineError(
                     f"{self.name}: systemd-nspawn process exited unexpectedly"
                 )
 
-            with self._notify_lock:
-                is_ready = self._notify_ready
-                container_pid = self._notify_leader_pid
-            if is_ready and container_pid is not None:
-                return container_pid
-
             # Print periodic warnings every 10s so the user knows we aren't deadlocked
             now = time.monotonic()
             if now - last_warning > 10.0:
@@ -2048,8 +2041,13 @@ class NspawnMachine(BaseMachine):
                 )
                 last_warning = now
 
-            time.sleep(delay)
-            delay = min(delay * 2, max_delay)
+            with self._notify_lock:
+                is_ready = self._notify_ready
+                container_pid = self._notify_leader_pid
+                if is_ready and container_pid is not None:
+                    return container_pid
+                # Wake on notify, keeping the exit check
+                self._notify_lock.wait(timeout=0.5)
 
     def _execute(
         self,
