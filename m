From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Thu, 13 Sep 2018 16:31:10 +0000
Message-ID: <46578.c421069599@nixpkgs.nixlore.dev>
In-Reply-To: <46578@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#issuecomment-421069599
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have updated the pull request with a better comment for why cc was used as a linker. Its ready to merge.

I still am not convinced this is incorrect usage. While in this case using ld would have been simple enough. For some complex libraries this is not always the case. Take for example `mpicc`, `mpif90` these are wrappers around gcc with linker and special compilation flags. So similarly using `gcc` for linking simplifies the process by not having to worry about the location of glibc, lm, ld-linux-x86-64.so.2, etc. Using `-Wl,--verbose` you can print all of the work done by `gcc` for linking.

Here are the linking flags used by `mpicc -showme:linker`

```
mpicc -showme:linker

gcc -I/usr/lib/x86_64-linux-gnu/openmpi/include/openmpi -I/usr/lib/x86_64-linux-gnu/openmpi/include/openmpi/opal/mca/event/libevent2022/libevent -I/usr/lib/x86_64-linux-gnu/openmpi/include/openmpi/opal/mca/event/libevent2022/libevent/include -I/usr/lib/x86_64-linux-gnu/openmpi/include -pthread -L/usr//lib -L/usr/lib/x86_64-linux-gnu/openmpi/lib -lmpi
```
