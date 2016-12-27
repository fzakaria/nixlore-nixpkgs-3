From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Tue, 27 Dec 2016 08:52:31 +0000
Message-ID: <21416.c269295854@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269295854
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's because, per the problems mentioned in the previous PR, I removed the patch to set `os::Shell::name` to the `${pkgs.stdenv}/bin/sh`, and [the variant of `subprocess`](https://github.com/apache/mesos/blob/a44b077ea0df54b77f05550979e1e97f39b15873/3rdparty/libprocess/include/process/subprocess_base.hpp#L419) that is used here is one that uses that shell (which is just `sh`). So `os::execvpe` fails with `errno` 2 (No such file or directory).

For the curious, here's what gets invoked:

```
slave# [    3.702704] mesos-slave[687]: XXX execing program: sh
slave# [    3.703439] mesos-slave[687]: XXX argv[0]=sh
slave# [    3.704073] mesos-slave[687]: XXX argv[1]=-c
slave# [    3.704733] mesos-slave[687]: XXX argv[2]=/nix/store/8gayxk8vg453asxypc1qvmvsbdarybcv-docker-1.12.5/libexec/docker/docker -H unix:///var/run/docker.sock --version
slave# [    3.705925] mesos-slave[687]: XXX envp[0]=LANG=en_US.UTF-8
slave# [    3.706767] mesos-slave[687]: XXX envp[1]=PATH=/nix/store/8gayxk8vg453asxypc1qvmvsbdarybcv-docker-1.12.5/bin:/nix/store/cymbr3a1s7d1zj4073mb85hb0vdrr4la-coreutils-8.26/bin:/nix/store/r2g04csk4flx3v9kf5g0i3h6j7m5wfq1-findutils-4.6.0/bin:/nix/store/rff8mpdyx6782qr12y65vc05f7n16qhb-gnugrep-2.27/bin:/nix/store/64xlllqh7gak9kf7g608ck5axd29r98k-gnused-4.2.2/bin:/nix/store/4maz3hyzx3m0m4w11988w8l8y4l9h2y7-systemd-231/bin:/nix/store/8gayxk8vg453asxypc1qvmvsbdarybcv-docker-1.12.5/sbin:/nix/store/cymbr3a1s7d1zj4073mb85hb0vdrr4la-coreutils-8.26/sbin:/nix/store/r2g04csk4flx3v9kf5g0i3h6j7m5wfq1-findutils-4.6.0/sbin:/nix/store/rff8mpdyx6782qr12y65vc05f7n16qhb-gnugrep-2.27/sbin:/nix/store/64xlllqh7gak9kf7g608ck5axd29r98k-gnused-4.2.2/sbin:/nix/store/4maz3hyzx3m0m4w11988w8l8y4l9h2y7-systemd-231/sbin
slave# [    3.709971] mesos-slave[687]: XXX envp[2]=JOURNAL_STREAM=8:12999
slave# [    3.710672] mesos-slave[687]: XXX envp[3]=GCOV_PREFIX=/tmp/xchg/coverage-data
slave# [    3.711411] mesos-slave[687]: XXX envp[4]=LOCALE_ARCHIVE=/nix/store/261s1323apwhv8xszff5w2nz2myrk1d8-glibc-locales-2.24/lib/locale/locale-archive
slave# [    3.712420] mesos-slave[687]: XXX envp[5]=MESOS_CONTAINERIZERS=mesos,docker
slave# [    3.713175] mesos-slave[687]: XXX envp[6]=TZDIR=/nix/store/aacmjq0zmkcwchaxz7zs5lnh176jv9qf-tzdata-2016f/share/zoneinfo
slave# [    3.714108] mesos-slave[687]: XXX envp[7]=LIBPROCESS_IP=0.0.0.0
slave# [    3.714812] mesos-slave[687]: XXX envp[8]=LIBPROCESS_PORT=5051
slave# [    3.715637] mesos-slave[687]: XXX failed to exec: (2) No such file or directory
```
