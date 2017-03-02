From: "David Terry" <davidterry@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode: add script to help updating package
Date: Thu, 02 Mar 2017 23:46:11 +0000
Message-ID: <23410.patch.5be99e60b9e8@nixpkgs.nixlore.dev>
In-Reply-To: <23410@nixpkgs.nixlore.dev>
References: <23410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23410/commits/5be99e60b9e89a28facbc52724aca85c67ec4762
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/get_update_info.py         | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100755 pkgs/applications/editors/vscode/get_update_info.py

diff --git a/pkgs/applications/editors/vscode/get_update_info.py b/pkgs/applications/editors/vscode/get_update_info.py
new file mode 100755
index 000000000000..92eca28f96e9
--- /dev/null
+++ b/pkgs/applications/editors/vscode/get_update_info.py
@@ -0,0 +1,66 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -p python3 curl -i python3
+
+from subprocess import run, PIPE
+from re import search
+
+
+# -----------------------------------------------------------------------------------
+
+def unshorten(short_url):
+    url = run(
+        ['curl', '-w', '"%{url_effective}\n"',
+         '-I', '-L', '-s', '-S', short_url, '-o', '/dev/null'],
+        stdout=PIPE
+    ).stdout.decode('utf8')
+    return url.strip('"\n')
+
+
+def version(url):
+    match = search(r'(?<=code-stable-code_)(.*)(?=-)', url)
+    return match.group(0)
+
+
+def revision(url):
+    match = search(r'(?<=stable\/)(.*)(?=\/code)', url)
+    return match.group(0)
+
+
+def sha256(url):
+    nix_prefetch_output = run(
+        ['nix-prefetch-url', url],
+        stdout=PIPE,
+        stderr=PIPE
+    ).stdout.decode('utf8')
+    return nix_prefetch_output.split('\n')[-2]
+
+
+def linux_url_extra(url):
+    match = search(r'code-stable-code_\d+\.\d+\.\d+-(.*)_.*\.tar.gz', url)
+    return match.group(1)
+
+
+# -----------------------------------------------------------------------------------
+
+if __name__ == '__main__':
+    linux_ia32_url = unshorten('https://vscode-update.azurewebsites.net/latest/linux-ia32/stable')
+    linux_x64_url = unshorten('https://vscode-update.azurewebsites.net/latest/linux-x64/stable')
+    darwin_url = unshorten('https://vscode-update.azurewebsites.net/latest/darwin/stable')
+
+    print('----------------------------------------------------------------------------')
+    print()
+    print('version:                {}'.format(version(linux_ia32_url)))
+    print('Revision:               {}'.format(revision(linux_ia32_url)))
+    print()
+    print('----------------------------------------------------------------------------')
+    print()
+    print('i686-linux sha256:      {}'.format(sha256(linux_ia32_url)))
+    print('x86_64-linux sha256:    {}'.format(sha256(linux_x64_url)))
+    print('x86_64-darwin sha256:   {}'.format(sha256(darwin_url)))
+    print()
+    print('--------------------------------------------------------------------------')
+    print()
+    print('i686-linux url extra:   {}'.format(linux_url_extra(linux_ia32_url)))
+    print('x86_64-linux url extra: {}'.format(linux_url_extra(linux_x64_url)))
+    print()
+    print('--------------------------------------------------------------------------')
