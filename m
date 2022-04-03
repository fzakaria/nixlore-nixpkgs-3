From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Sun, 03 Apr 2022 08:43:12 +0000
Message-ID: <21345.c1086804820@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-1086804820
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this with multiple machines on `22.05pre365448.1063244793d`.

kate:
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- -------------------
 68.96    0.524305           2    212286    198879 statx
  9.22    0.070089           2     32874     30061 readlink
  6.62    0.050304           3     16336      1420 newfstatat
  4.01    0.030460           3      9786      4088 access
  2.47    0.018805           2      7003      4120 openat
  2.34    0.017766           5      3094         2 read
  1.92    0.014630        4876         3           wait4
  0.91    0.006915           5      1350       289 futex
  0.80    0.006065           2      2919           close
```

konsole:
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- -------------------
 36.86    0.032791           2     13091     12020 statx
 12.89    0.011472           2      4084      3359 openat
  9.37    0.008339        8339         1           wait4
  4.91    0.004372           3      1457      1163 access
  4.78    0.004254           1      2217      1372 newfstatat
  4.62    0.004108           9       449       128 futex
  4.51    0.004013           2      1891      1674 readlink
  4.12    0.003670           3      1034           mmap
  2.77    0.002465           1      1650           getpid
```

I suspect this is related to `XDG_DATA_DIRS` which is `6398` characters long. With konsole, clearing it reduces the amount of `statx` calls to `5656` (and starts faster). The konsole wrapper itself adds another `3345` characters, bringing the total to `9743`. 

This is almost certainly related to https://github.com/NixOS/nixpkgs/issues/126590
