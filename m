From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test-driver.py: sleep in between executing things periodically inside the vm
Date: Mon, 02 Dec 2019 23:35:46 +0000
Message-ID: <74868.patch.e36394827acf@nixpkgs.nixlore.dev>
In-Reply-To: <74868@nixpkgs.nixlore.dev>
References: <74868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74868/commits/e36394827acfb8c5090bdffa5c71b692e153a2bb
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while it's fine to use an endless loop on a blocking socket, we
can't do the same with executing commands inside the VM. instead, wait
1sec in between each interval.
---
 nixos/lib/test-driver/test-driver.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 02c172c4a4d6..cf6a47ef9026 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -331,6 +331,7 @@ class Machine:
                         )
             if state == "active":
                 return True
+            time.sleep(1)
 
     def get_unit_info(self, unit: str, user: Optional[str] = None) -> Dict[str, str]:
         status, lines = self.systemctl('--no-pager show "{}"'.format(unit), user)
@@ -426,6 +427,7 @@ class Machine:
                 status, output = self.execute(command)
                 if status == 0:
                     return output
+                time.sleep(1)
 
     def wait_until_fails(self, command: str) -> str:
         with self.nested("waiting for failure: {}".format(command)):
@@ -433,6 +435,7 @@ class Machine:
                 status, output = self.execute(command)
                 if status != 0:
                     return output
+                time.sleep(1)
 
     def wait_for_shutdown(self) -> None:
         if not self.booted:
@@ -460,6 +463,7 @@ class Machine:
                 text = self.get_tty_text(tty)
                 if len(matcher.findall(text)) > 0:
                     return True
+                time.sleep(1)
 
     def send_chars(self, chars: List[str]) -> None:
         with self.nested("sending keys ‘{}‘".format(chars)):
@@ -472,6 +476,7 @@ class Machine:
                 status, _ = self.execute("test -e {}".format(filename))
                 if status == 0:
                     return True
+                time.sleep(1)
 
     def wait_for_open_port(self, port: int) -> None:
         def port_is_open(_: Any) -> bool:
@@ -712,6 +717,7 @@ class Machine:
                 status, _ = self.execute("[ -e /tmp/.X11-unix/X0 ]")
                 if status == 0:
                     return
+                time.sleep(1)
 
     def get_window_names(self) -> List[str]:
         return self.succeed(
