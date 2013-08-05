From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVidia patch for 3.10 changed and no longer applies cleanly against the kernel
Date: Mon, 05 Aug 2013 21:24:44 +0000
Message-ID: <803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/803
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel310patch from projects.archlinux.org has changed its hash, and when I update the hash, it no longer applies cleanly.

```
   kernel310patch = fetchurl {
     url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/nvidia-linux-3.10.patch?h=packages/nvidia";
-    sha256 = "0nhzg6jdk9sf1vzj519gqi8a2n9xydhz2bcz472pss2cfgbc1ahb";
+    sha256 = "178aj87r8jijdfv227y8dc4zngsj1rszxdgpvixlg6dv7xlfl6j2";
   };
```

```
applying patch /nix/store/izf0va3hdk7wgbm9r46cvwjmbx8h5rd5-nvidia
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/modules/nvidia-kernel/nv-i2c.c b/modules/nvidia-kernel/nv-i2c.c
|index a702506..ece9c3c 100644
|--- a/modules/nvidia-kernel/nv-i2c.c
|+++ b/modules/nvidia-kernel/nv-i2c.c
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 26
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/modules/nvidia-kernel/nv-procfs.c b/modules/nvidia-kernel/nv-procfs.c
|index 3e05ef5..75fc7e0 100644
|--- a/modules/nvidia-kernel/nv-procfs.c
|+++ b/modules/nvidia-kernel/nv-procfs.c
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
patch unexpectedly ends in middle of line
1 out of 1 hunk ignored
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/803
