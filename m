From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scylladb don't compile on nixos
Date: Sun, 06 Oct 2019 17:22:32 +0000
Message-ID: <70049.c538768311@nixpkgs.nixlore.dev>
In-Reply-To: <70049@nixpkgs.nixlore.dev>
References: <70049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70049#issuecomment-538768311
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh yeah I wrote a patch for `scylladb` to handle the case of `/etc/os-release` not being present and after that, this error log showed up.

Edit: I found my patch. Its really simple, just to fix the error.

```diff
diff --git a/configure.py b/configure.py
index 25ca951ac..454140420 100755
--- a/configure.py
+++ b/configure.py
@@ -36,13 +36,16 @@ tempfile.tempdir = "./build/tmp"

 configure_args = str.join(' ', [shlex.quote(x) for x in sys.argv[1:]])

-for line in open('/etc/os-release'):
-    key, _, value = line.partition('=')
-    value = value.strip().strip('"')
-    if key == 'ID':
-        os_ids = [value]
-    if key == 'ID_LIKE':
-        os_ids += value.split(' ')
+try:
+    for line in open('/etc/os-release'):
+        key, _, value = line.partition('=')
+        value = value.strip().strip('"')
+        if key == 'ID':
+            os_ids = [value]
+        if key == 'ID_LIKE':
+            os_ids += value.split(' ')
+except FileNotFoundError:
+    os_ids = ["linux"]


 # distribution "internationalization", converting package names.

```

By building `scylladb` with that patch, I get the error log shown above.
