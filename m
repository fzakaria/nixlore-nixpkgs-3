From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] system-boot-builder: verify signed efi programs before moving them in to place
Date: Sun, 13 Jan 2019 23:05:39 +0000
Message-ID: <53901.patch.021d0787947a@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/021d0787947ac2a6a3879cb12c490635893f478b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 30 ++++++++++++++-----
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6347153d953c..be549b0108a6 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -169,13 +169,29 @@ def write_secureboot_entry(profile, generation, machine_id):
         os.rename(entry_tmp, entry_file)
 
 def sign_path(src, output):
-    subprocess.check_call([
-        "@sbsigntool@/bin/sbsign",
-        "--key", "@signingKey@",
-        "--cert", "@signingCertificate@",
-        "--output", output,
-        src
-    ])
+    with tempfile.TemporaryDirectory() as tmpdir:
+        print(f"Signing {output}")
+        subprocess.check_call([
+            "@sbsigntool@/bin/sbsign",
+            "--key", "@signingKey@",
+            "--cert", "@signingCertificate@",
+            "--output", f"{tmpdir}/signed",
+            src
+        ])
+
+        # Very likely to move across filesystems, so use
+        # shutil.move over os.rename.
+        shutil.move(f"{tmpdir}/signed", f"{output}.tmp")
+        try:
+            subprocess.check_call([
+                "@sbsigntool@/bin/sbverify",
+                "--cert", "@signingCertificate@",
+                f"{output}.tmp",
+            ])
+            os.rename(f"{output}.tmp", output)
+        except:
+            os.unlink(f"{output}.tmp")
+            raise
 
 def mkdir_p(path):
     try:
