From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow: build fails with cuda 10.2
Date: Sat, 04 Jan 2020 15:34:29 +0000
Message-ID: <76935.c570794778@nixpkgs.nixlore.dev>
In-Reply-To: <76935@nixpkgs.nixlore.dev>
References: <76935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76935#issuecomment-570794778
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to apply the following patch (as suggested by https://github.com/tensorflow/tensorflow/issues/34429):

``` patch
--- a/third_party/nccl/build_defs.bzl.tpl~	2020-01-04 16:31:43.317721408 +0100
+++ b/third_party/nccl/build_defs.bzl.tpl	2020-01-04 16:31:48.091632861 +0100
@@ -113,7 +113,6 @@ def _device_link_impl(ctx):
             "--cmdline=--compile-only",
             "--link",
             "--compress-all",
-            "--bin2c-path=%s" % bin2c.dirname,
             "--create=%s" % tmp_fatbin.path,
             "--embedded-fatbin=%s" % fatbin_h.path,
         ] + images,
```
