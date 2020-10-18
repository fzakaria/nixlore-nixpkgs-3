From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Sun, 18 Oct 2020 02:51:35 +0000
Message-ID: <21345.c711108728@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-711108728
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still seeing quite long start-up time due to icon searching on NixOS 20.09:
```
$ nix run nixpkgs.kdeApplications.kate -c strace --summary --timestamps=unix,ms -o log kate
$ tail log
...
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- -------------------
 84.58    1.125760           4    251142    250137 access
  4.81    0.063955           4     14939     10959 statx
  2.17    0.028833           4      6838       747 stat
  2.00    0.026677           5      4526      2667 openat
  1.59    0.021119           3      5753         8 lstat
  1.52    0.020274          10      1879           close
  0.65    0.008661           7      1107       212 futex
...
```
