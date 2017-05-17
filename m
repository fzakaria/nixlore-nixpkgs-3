From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Wed, 17 May 2017 06:28:01 +0000
Message-ID: <25609.c301998021@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-301998021
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an email from Hydra that job nixpkgs:trunk:nbstripout.i686-linux has failed to build.
https://hydra.nixos.org/build/52896671/nixlog/4
```
Below is the build log of derivation /nix/store/ypkfplkaw6dd3vbms3v9jf54iik4flkz-python2.7-cram-0.7.drv. It was built on root@ike.ewi.tudelft.nl.
...
patching script interpreter paths in /nix/store/dyhnjv4ry6f8y375w154lbk1hy172p9q-python2.7-cram-0.7
wrapping `/nix/store/dyhnjv4ry6f8y375w154lbk1hy172p9q-python2.7-cram-0.7/bin/cram'...
running install tests
..s..!
--- tests/interactive.t
+++ tests/interactive.t.err
@@ -277,11 +277,22 @@
      \d (re)
   Accept this change? [yN] y
   patch failed
-  examples/fail.t: merge failed
-  
-  # Ran 1 tests, 0 skipped, 1 failed.
-  [1]
-  $ md5 examples/fail.t examples/fail.t.err
-  .*\b0f598c2b7b8ca5bcb8880e492ff6b452\b.* (re)
-  .*\b7a23dfa85773c77648f619ad0f9df554\b.* (re)
+  Traceback (most recent call last):
+    File "/build/cram-0.7/tests/../scripts/cram", line 7, in <module>
+      sys.exit(cram.main(sys.argv[1:]))
+    File "/nix/store/dyhnjv4ry6f8y375w154lbk1hy172p9q-python2.7-cram-0.7/lib/python2.7/site-packages/cram/_main.py", line 197, in main
+      refout, postout, diff = test()
+    File "/nix/store/dyhnjv4ry6f8y375w154lbk1hy172p9q-python2.7-cram-0.7/lib/python2.7/site-packages/cram/_cli.py", line 121, in testwrapper
+      if _patch(patchcmd, diff):
+    File "/nix/store/dyhnjv4ry6f8y375w154lbk1hy172p9q-python2.7-cram-0.7/lib/python2.7/site-packages/cram/_cli.py", line 54, in _patch
+      out, retcode = execute([cmd, '-p0'], stdin=b('').join(diff))
+    File "/nix/store/dyhnjv4ry6f8y375w154lbk1hy172p9q-python2.7-cram-0.7/lib/python2.7/site-packages/cram/_process.py", line 53, in execute
+      out, err = p.communicate(stdin)
+    File "/nix/store/0rxia0hk1pr3qalfk3j5hq7r20szhm6r-python-2.7.13/lib/python2.7/subprocess.py", line 469, in communicate
+      self.stdin.close()
+  IOError: [Errno 32] Broken pipe
+  [1]
+  $ md5 examples/fail.t examples/fail.t.err
+  0f598c2b7b8ca5bcb8880e492ff6b452  examples/fail.t
+  7a23dfa85773c77648f619ad0f9df554  examples/fail.t.err
   $ rm patch examples/fail.t.err
ss...
# Ran 11 tests, 3 skipped, 1 failed.

builder for ‘/nix/store/ypkfplkaw6dd3vbms3v9jf54iik4flkz-python2.7-cram-0.7.drv’ failed with exit code 1
```
So, `python2.7-cram` fails on i686 with `BrokenPipe` error. I have no idea what could be wrong.. Should I fix this somehow?
