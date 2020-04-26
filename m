From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] linux/hardened/update.py: pass encoding to subprocess
Date: Sun, 26 Apr 2020 19:11:32 +0000
Message-ID: <86074.patch.5a5a2d0342ee@nixpkgs.nixlore.dev>
In-Reply-To: <86074@nixpkgs.nixlore.dev>
References: <86074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86074/commits/5a5a2d0342ee6610f14a7024c6b01ab6261749f9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/hardened/update.py | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
index be955efbb53b..3958c85fe206 100755
--- a/pkgs/os-specific/linux/kernel/hardened/update.py
+++ b/pkgs/os-specific/linux/kernel/hardened/update.py
@@ -52,14 +52,18 @@ MIN_KERNEL_VERSION: Version = [4, 14]
 def run(*args: Union[str, Path]) -> subprocess.CompletedProcess[bytes]:
     try:
         return subprocess.run(
-            args, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
+            args,
+            check=True,
+            stdout=subprocess.PIPE,
+            stderr=subprocess.PIPE,
+            encoding="utf-8",
         )
     except subprocess.CalledProcessError as err:
         print(
             f"error: `{err.cmd}` failed unexpectedly\n"
             f"status code: {err.returncode}\n"
-            f'stdout:\n{err.stdout.decode("utf-8").strip()}\n'
-            f'stderr:\n{err.stderr.decode("utf-8").strip()}',
+            f"stdout:\n{err.stdout.strip()}\n"
+            f"stderr:\n{err.stderr.strip()}",
             file=sys.stderr,
         )
         sys.exit(1)
@@ -67,7 +71,7 @@ def run(*args: Union[str, Path]) -> subprocess.CompletedProcess[bytes]:
 
 def nix_prefetch_url(url: str) -> Tuple[str, Path]:
     output = run("nix-prefetch-url", "--print-path", url).stdout
-    sha256, path = output.decode("utf-8").strip().split("\n")
+    sha256, path = output.strip().split("\n")
     return sha256, Path(path)
 
 
@@ -83,6 +87,7 @@ def verify_openpgp_signature(
                 ("gpgv", "--keyring", keyring, sig_path, data_path),
                 check=True,
                 stderr=subprocess.PIPE,
+                encoding="utf-8",
             )
             return True
         except subprocess.CalledProcessError as err:
@@ -90,7 +95,7 @@ def verify_openpgp_signature(
                 f"error: signature for {name} failed to verify!",
                 file=sys.stderr,
             )
-            print(err.stderr.decode("utf-8"), file=sys.stderr, end="")
+            print(err.stderr, file=sys.stderr, end="")
             return False
 
 
@@ -182,7 +187,7 @@ for filename in os.listdir(NIXPKGS_KERNEL_PATH):
         kernel_version = parse_version(
             run(
                 "nix", "eval", "--impure", "--raw", "--expr", nix_version_expr,
-            ).stdout.decode("utf-8")
+            ).stdout
         )
         if kernel_version < MIN_KERNEL_VERSION:
             continue
