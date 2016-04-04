From: "darealshinji" <darealshinji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf now refuses to edit read-only files (was: Citrix Receiver fails to install on 16.03)
Date: Mon, 04 Apr 2016 15:00:05 +0000
Message-ID: <14440.c205337932@nixpkgs.nixlore.dev>
In-Reply-To: <14440@nixpkgs.nixlore.dev>
References: <14440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14440#issuecomment-205337932
X-GitHub-Login: darealshinji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch seems to fix the issue for me (tested on a local read-only binary).
What it does is: copy file permissions, change permission to write-access (0600), do the modifications and then set the old permissions (i.e. 0444).
``` diff
diff --git a/src/patchelf.cc b/src/patchelf.cc
index 91abc6e..3cc66c1 100644
--- a/src/patchelf.cc
+++ b/src/patchelf.cc
@@ -388,7 +388,16 @@ void ElfFile<ElfFileParamNames>::sortShdrs()

 static void writeFile(string fileName)
 {
-    int fd = open(fileName.c_str(), O_TRUNC | O_WRONLY);
+    struct stat st;
+    int fd;
+
+    if (stat(fileName.c_str(), &st) != 0)
+        error("stat");
+
+    if (chmod(fileName.c_str(), 0600) != 0)
+        error("chmod");
+
+    fd = open(fileName.c_str(), O_TRUNC | O_WRONLY);
     if (fd == -1)
         error("open");

@@ -397,6 +406,9 @@ static void writeFile(string fileName)

     if (close(fd) != 0)
         error("close");
+
+    if (chmod(fileName.c_str(), st.st_mode) != 0)
+        error("chmod");
 }



```
edit: fixed patch
