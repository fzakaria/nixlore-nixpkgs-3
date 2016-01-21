From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgltf (libreoffice dep) broken again: autogeneration of libreoffice-srcs.nix wipes out a fix
Date: Thu, 21 Jan 2016 14:52:16 +0000
Message-ID: <12523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12523
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already fixed once (in `7c61106bf3f7647920f6a58e651140071640e43a`), but `libreoffice-srcs.nix` was apparently regenerated and the fix undone:

```
 deepfire@andromedae:~]$ nsr /nix/store/qg6i9r9ykipk21ik4srrmj9g0rhk63vg-libgltf-0.0.2.tar.bz2.drv
these derivations will be built:
 /nix/store/qg6i9r9ykipk21ik4srrmj9g0rhk63vg-libgltf-0.0.2.tar.bz2.drv
building path(s) ‘/nix/store/7sms8s1nf2rlzsr61lz5cdj0525g7wix-libgltf-0.0.2.tar.bz2’
trying http://dev-www.libreoffice.org/src/libgltf-0.0.2.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
error: cannot download libgltf-0.0.2.tar.bz2 from any mirror
builder for ‘/nix/store/qg6i9r9ykipk21ik4srrmj9g0rhk63vg-libgltf-0.0.2.tar.bz2.drv’ failed with exit code 1
```

The fix (by @vcunat, which I reapplied and it still helps) was:

```
---------- pkgs/applications/office/libreoffice/libreoffice-srcs.nix ----------
index 0e75257..a70d5a7 100644
@@ -323,6 +323,7 @@
   name = "libgltf-0.0.2.tar.bz2";
   md5 = "d63a9f47ab048f5009d90693d6aa6424";
   brief = true;
+  subDir = "libgltf/";
 }
 {
   name = "liblangtag-0.5.1.tar.bz2";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12523
