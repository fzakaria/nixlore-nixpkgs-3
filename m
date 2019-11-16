From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] NixOS Python test driver: add several docstrings
Date: Sat, 16 Nov 2019 13:09:49 +0000
Message-ID: <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
In-Reply-To: <73496@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496/commits/94c6b6adf48da03e3866f747828b52062a9b113e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos_test_driver/nixos_test_driver.py        | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
index 42ff8b4d9a5d..d9b2773ad3ad 100644
--- a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
+++ b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
@@ -95,10 +95,12 @@ machines: "List[Machine]"
 
 
 def eprint(*args: object, **kwargs: Any) -> None:
+    """Print to stderr."""
     print(*args, file=sys.stderr, **kwargs)
 
 
 def create_vlan(vlan_nr: str) -> Tuple[str, str, "subprocess.Popen[bytes]", Any]:
+    """Create a VLAN."""
     global log
     log.log("starting VDE switch for network {}".format(vlan_nr))
     vde_socket = os.path.abspath("./vde{}.ctl".format(vlan_nr))
@@ -137,6 +139,8 @@ def retry(fn: Callable) -> None:
 
 
 class Logger:
+    """Logger class."""
+
     def __init__(self) -> None:
         self.logfile = os.environ.get("LOGFILE", "/dev/null")
         self.logfile_handle = open(self.logfile, "wb")
@@ -201,6 +205,8 @@ class Logger:
 
 
 class Machine:
+    """Machine class."""
+
     def __init__(self, args: Dict[str, Any]) -> None:
         if "name" in args:
             self.name = args["name"]
@@ -284,9 +290,16 @@ class Machine:
         return start_command
 
     def is_up(self) -> bool:
+        """Check whether the machine is up and available."""
         return self.booted and self.connected
 
     def log(self, msg: str) -> None:
+        """Log the given ``msg``.
+
+        Args:
+            msg: Message to log.
+
+        """
         self.logger.log(msg, {"machine": self.name})
 
     def nested(self, msg: str, attrs: Dict[str, str] = {}) -> _GeneratorContextManager:
@@ -774,6 +787,7 @@ def run_tests() -> None:
 
 @contextmanager
 def subtest(name: str) -> Iterator[None]:
+    """Context manager for running a subtest."""
     global nr_tests
     global nr_succeeded
 
@@ -790,6 +804,7 @@ def subtest(name: str) -> Iterator[None]:
 
 
 def main() -> None:
+    """Main entry point for running the test driver."""
     log = Logger()
 
     vlan_nrs = list(dict.fromkeys(os.environ["VLANS"].split()))
