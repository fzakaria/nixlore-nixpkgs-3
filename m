From: "korayal" <korayal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.tensorflow.x86_64-darwin fails to build
Date: Wed, 06 May 2020 06:42:55 +0000
Message-ID: <86968.c624470916@nixpkgs.nixlore.dev>
In-Reply-To: <86968@nixpkgs.nixlore.dev>
References: <86968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86968#issuecomment-624470916
X-GitHub-Login: korayal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [_execute()](https://github.com/tensorflow/tensorflow/blob/5d80e1e8e6ee999be7db39461e0e79c90403a2e4/third_party/py/python_configure.bzl#L55) function defined in the same file fails any execution that has something printed in their `stderr`.

I do not think this is the correct solution for this issue, but it looks like the `bash` shell that is used by this `_execute()` call is the one dumping this **warning**, so using a patch like this allowed me to build this package (which took ~2 hours):

``` diff
diff --git a/third_party/py/python_configure.bzl b/third_party/py/python_configure.bzl
index d1b1e59492..c1cb37fbd5 100644
--- a/third_party/py/python_configure.bzl
+++ b/third_party/py/python_configure.bzl
@@ -52,7 +52,7 @@ def _execute(
       the result of repository_ctx.execute(cmdline)
     """
     result = repository_ctx.execute(cmdline)
-    if result.stderr or not (empty_stdout_fine or result.stdout):
+    if result.return_code != 0:
         _fail("\n".join([
             error_msg.strip() if error_msg else "Repository command failed",
             result.stderr.strip(),
```
