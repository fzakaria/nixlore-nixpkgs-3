From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nvidiaLegacy340 on unstable release.
Date: Wed, 12 Aug 2015 14:46:08 +0000
Message-ID: <9218.c130327300@nixpkgs.nixlore.dev>
In-Reply-To: <9218@nixpkgs.nixlore.dev>
References: <9218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9218#issuecomment-130327300
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://devtalk.nvidia.com/default/topic/813458/linux/linux-4-0-rc1-346-35-build-error-_cr4-functions-fix/

This patch should work, on linux kernels over 3.20:

``` patch
--- nv-pat.c~   2015-02-22 20:39:43.889075396 -0800
+++ nv-pat.c    2015-02-22 20:29:33.519735577 -0800
@@ -35,8 +35,8 @@
     unsigned long cr0 = read_cr0();
     write_cr0(((cr0 & (0xdfffffff)) | 0x40000000));
     wbinvd();
-    *cr4 = read_cr4();
-    if (*cr4 & 0x80) write_cr4(*cr4 & ~0x80);
+    *cr4 = __read_cr4();
+    if (*cr4 & 0x80) __write_cr4(*cr4 & ~0x80);
     __flush_tlb();
 }

@@ -46,7 +46,7 @@
     wbinvd();
     __flush_tlb();
     write_cr0((cr0 & 0x9fffffff));
-    if (cr4 & 0x80) write_cr4(cr4);
+    if (cr4 & 0x80) __write_cr4(cr4);
 }

 static int nv_determine_pat_mode(void)
```

But I'm new to nixos and have no idea how to apply it.
