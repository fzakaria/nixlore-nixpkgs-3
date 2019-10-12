From: "mhhf" <mhhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Sat, 12 Oct 2019 13:18:54 +0000
Message-ID: <63705.c541324359@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-541324359
X-GitHub-Login: mhhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right place to ask but i'm struggling making opencl work: while this PR successfully finds a opencl platform with `opencl-info` [(output)](https://gist.github.com/mhhf/0fe290b1328a7e66058ba5c8814aef6c), it fails to do so with clinfo and any other tool depending on opencl:
```
$ clinfo
Number of platforms                               0
```
however, `strace` tells me that it could successfully locate the correct icd and lib:
```
$ strace clinfo
...
openat(AT_FDCWD, "/run/opengl-driver/etc/OpenCL/vendors/intel-neo.icd", O_RDONLY) = 4
...
openat(AT_FDCWD, "/nix/store/y6ip2sw1g2l796n7hvxr72hf6pcrp9rm-intel-compute-runtime-19.34.13959/lib/intel-opencl/libigdrcl.so", O_RDONLY|O_CLOEXEC) = 4
```
am i missing something trivial?
@gloaming
