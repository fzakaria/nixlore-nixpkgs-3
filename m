From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: include libnss_sss.so
Date: Sun, 02 Mar 2014 16:12:38 +0000
Message-ID: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If some system uses name service switch (NSS) with system security service (SSS), then `getpwuid` system function call seeks for `libnss_sss.so` in glibc location, but current `glibc` installation from `nixpkgs` does not have the shared library. If including this shared library does not interfere with other system, we had better include it in glibc for a wider usage of nix (I think many cluster setup in acedemia use this setup since it is often used in Redhat Enterprise Linux)

Relevant links are the following: 
  http://stackoverflow.com/questions/18570177/getpwuid-returns-null-for-ldap-user

I checked the C program in the above stackoverflow article, and on my system I got the following error from `strace getpwuid_bug-64bit`: The error shows just the same case as the article: 

```
...
open("/afs/cern.ch/work/i/ikim/public/nix/store/ajxm2vjgpyd3dgh20699czj60c61w67p-glibc-2.18/lib/libnss_sss.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
write(1, "getpwuid returns NULL, errno=0\n", 31getpwuid returns NULL, errno=0
) = 31
exit_group(1)  
```

This issue is related to https://github.com/NixOS/nix/issues/209 (nix installation failed due to the `getpwuid` behavior).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1868
