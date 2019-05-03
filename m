From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublimetext3 fails to run
Date: Fri, 03 May 2019 00:19:31 +0000
Message-ID: <60807.c488876868@nixpkgs.nixlore.dev>
In-Reply-To: <60807@nixpkgs.nixlore.dev>
References: <60807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60807#issuecomment-488876868
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can’t come up with a better explanation than undefined behaviour because the presence of the `rewrite` call (does not even have to be used) is all it takes:

```patch
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -171,5 +171,6 @@
 {
     void * (*__dlopen_real) (const char *, int) = dlsym(RTLD_NEXT, "dlopen");
     char buf[PATH_MAX];
-    return __dlopen_real(rewrite(filename, buf), flag);
+    printf("************************* Rewriting %s → %s, same: %d\n", filename, rewrite(filename, buf), filename == rewrite(filename, buf));
+    return __dlopen_real(filename, flag);
 }
```
