From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Sun, 12 Apr 2020 21:31:40 +0000
Message-ID: <84803.c612678829@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-612678829
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 how do we fix this here then? I tried applying NixOS/nix#3488 on top of nixStable (I had to adapt the patch due to lack of `value_or` in 2.3.4), but it's still failing. Below is the patch I added to nixStable

```
diff -Naur a/src/libmain/shared.cc b/src/libmain/shared.cc
--- a/src/libmain/shared.cc     2020-04-12 13:44:54.000000000 -0700
+++ b/src/libmain/shared.cc     2020-04-12 14:01:57.000000000 -0700
@@ -155,7 +155,7 @@
        sshd). This breaks build users because they don't have access
        to the TMPDIR, in particular in ‘nix-store --serve’. */
 #if __APPLE__
-    if (getuid() == 0 && hasPrefix(getEnv("TMPDIR"), "/var/folders/"))
+    if (hasPrefix(getEnv("TMPDIR", "/tmp"), "/var/folders/"))
         unsetenv("TMPDIR");
 #endif
 }
```
