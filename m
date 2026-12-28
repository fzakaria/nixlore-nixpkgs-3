From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: fix nspawn setup when /var is not writable
Date: Mon, 28 Dec 2026 08:46:14 +0000
Message-ID: <608391.patch.6188c75704c3@nixpkgs.nixlore.dev>
In-Reply-To: <608391@nixpkgs.nixlore.dev>
References: <608391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608391/commits/6188c75704c36b9a90f9bf0eadbc74e2923e798f
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `sandbox-paths` contains a path below /var, the Nix daemon creates
/var in the sandbox and the build user cannot write to it. The driver
then failed to create the /var/run symlink. Mount a tmpfs over /var in
that case, as is already done for /run.

Fixes #608249

Assisted-by: Claude Code 2.1.358 (claude-opus-5-6)
---
 nixos/lib/test-driver/src/test_driver/driver.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 47ed6c1c0715..124723f399a2 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -272,6 +272,10 @@ class Driver:
         # check if /var/run is a symlink to /run
         if not (os.path.exists("/var/run") and os.path.samefile("/var/run", "/run")):
             Path("/var").mkdir(parents=True, exist_ok=True)
+            # /var is not writable if the Nix daemon created it as the parent
+            # of a path in `sandbox-paths`, e.g. /var/cache/ccache
+            if not os.access("/var", os.W_OK):
+                subprocess.run(["mount", "-t", "tmpfs", "none", "/var"], check=True)
             subprocess.run(["ln", "-s", "/run", "/var/run"], check=True)
 
         # check if /sys/fs/cgroup is mounted as cgroup2
