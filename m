From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomachine-client needs libpulse
Date: Wed, 19 Dec 2018 01:29:02 +0000
Message-ID: <52507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52507
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound is not working.

```
$ strace -f nxplayer |& tee stracelog
$ cat stracelog | grep pulse
[pid  1255] openat(AT_FDCWD, "/run/opengl-driver/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  1255] openat(AT_FDCWD, "/nix/store/nz27yv2lrmwwq5bh192f1zvp8h5w70w7-nomachine-client-6.4.6_1/NX/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  1255] openat(AT_FDCWD, "/nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

If I do the following (look for libpulse.so.0 with find, and add it manually), sound starts working

    LD_LIBRARY_PATH=/nix/store/dl6q0sya45sij9gmn0xnchiq484ayn86-libpulseaudio-12.2/lib/ nxplayer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52507
