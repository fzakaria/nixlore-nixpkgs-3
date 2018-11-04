From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity: upgrade to v3.0.0
Date: Sun, 04 Nov 2018 21:03:09 +0000
Message-ID: <49269.c435705722@nixpkgs.nixlore.dev>
In-Reply-To: <49269@nixpkgs.nixlore.dev>
References: <49269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49269#issuecomment-435705722
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress on this (see jbedo/nixpkgs@235da00734867ccff548e256946cbf6daf066b1d). Everything compiles fine, and the build/pull commands work fine too. However, actually using a container seems broken:

```
DEBUG   [U=1000,P=30725]   create()                      Chroot into /var/singularity/mnt/session/final
DEBUG   [U=1000,P=30741]   Chroot()                      Change current directory to /var/singularity/mnt/session/final
DEBUG   [U=1000,P=30741]   Chroot()                      Hold reference to host / directory
DEBUG   [U=1000,P=30741]   Chroot()                      Called pivot_root on /var/singularity/mnt/session/final
DEBUG   [U=1000,P=30741]   Chroot()                      Change current directory to host / directory
DEBUG   [U=1000,P=30741]   Chroot()                      Apply slave mount propagation for host / directory
DEBUG   [U=1000,P=30741]   Chroot()                      Called unmount(/, syscall.MNT_DETACH)
DEBUG   [U=1000,P=30741]   Chroot()                      Changing directory to / to avoid getpwd issues
DEBUG   [U=1000,P=30725]   create()                      Chdir into / to avoid errors
DEBUG   [U=1000,P=30740]   set_parent_death_signal()     Set parent death signal to 9
DEBUG   [U=1000,P=30740]   prepare_scontainer_stage()    Entering in scontainer stage 2
VERBOSE [U=1000,P=30740]   startup()                     Execute scontainer stage 2
FATAL   [U=1000,P=30740]   SContainer()                  exec /.singularity.d/actions/shell failed: no such file or directory
```

After messing around with this a fair bit, I think it's an upstream bug. I'll open an issue upstream and see if it can be resolved.
