From: "pikeas" <pikeas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 27 Aug 2015 07:20:50 +0000
Message-ID: <9215.c135318675@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-135318675
X-GitHub-Login: pikeas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls -al /usr/lib/libSystem*
-rwxr-xr-x  1 root  wheel  52960 May 31 04:52 /usr/lib/libSystem.B.dylib
-rwxr-xr-x  1 root  wheel  60576 Jun 22 15:05 /usr/lib/libSystem.B_debug.dylib
lrwxr-xr-x  1 root  wheel     17 Feb 16  2015 /usr/lib/libSystem.dylib -> libSystem.B.dylib
lrwxr-xr-x  1 root  wheel     23 Jul 27 11:23 /usr/lib/libSystem_debug.dylib -> libSystem.B_debug.dylib
$ stat /usr/lib/libSystem.B.dylib
16777221 26968976 -rwxr-xr-x 1 root wheel 0 52960 "Aug 22 19:27:52 2015" "May 31 04:52:01 2015" "Jul 27 11:29:03 2015" "May 31 04:52:01 2015" 4096 24 0x20 /usr/lib/libSystem.B.dylib
$ otool -L /usr/lib/libSystem.B.dylib
/usr/lib/libSystem.B.dylib:
    /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1213.0.0)
    /usr/lib/system/libcache.dylib (compatibility version 1.0.0, current version 69.0.0)
    /usr/lib/system/libcommonCrypto.dylib (compatibility version 1.0.0, current version 60061.30.1)
    /usr/lib/system/libcompiler_rt.dylib (compatibility version 1.0.0, current version 35.0.0)
    /usr/lib/system/libcopyfile.dylib (compatibility version 1.0.0, current version 1.0.0)
    /usr/lib/system/libcorecrypto.dylib (compatibility version 1.0.0, current version 233.30.1)
    /usr/lib/system/libdispatch.dylib (compatibility version 1.0.0, current version 442.1.4)
    /usr/lib/system/libdyld.dylib (compatibility version 1.0.0, current version 353.2.1)
    /usr/lib/system/libkeymgr.dylib (compatibility version 1.0.0, current version 28.0.0)
    /usr/lib/system/liblaunch.dylib (compatibility version 1.0.0, current version 559.30.1)
    /usr/lib/system/libmacho.dylib (compatibility version 1.0.0, current version 862.0.0)
    /usr/lib/system/libquarantine.dylib (compatibility version 1.0.0, current version 76.20.1)
    /usr/lib/system/libremovefile.dylib (compatibility version 1.0.0, current version 35.0.0)
    /usr/lib/system/libsystem_asl.dylib (compatibility version 1.0.0, current version 267.0.0)
    /usr/lib/system/libsystem_blocks.dylib (compatibility version 1.0.0, current version 65.0.0)
    /usr/lib/system/libsystem_c.dylib (compatibility version 1.0.0, current version 1044.10.1)
    /usr/lib/system/libsystem_configuration.dylib (compatibility version 1.0.0, current version 699.30.1)
    /usr/lib/system/libsystem_coreservices.dylib (compatibility version 1.0.0, current version 9.0.0)
    /usr/lib/system/libsystem_coretls.dylib (compatibility version 1.0.0, current version 35.30.2)
    /usr/lib/system/libsystem_dnssd.dylib (compatibility version 1.0.0, current version 576.30.4)
    /usr/lib/system/libsystem_info.dylib (compatibility version 1.0.0, current version 459.20.1)
    /usr/lib/system/libsystem_kernel.dylib (compatibility version 1.0.0, current version 2782.30.5)
    /usr/lib/system/libsystem_m.dylib (compatibility version 1.0.0, current version 3086.1.0)
    /usr/lib/system/libsystem_malloc.dylib (compatibility version 1.0.0, current version 53.30.1)
    /usr/lib/system/libsystem_network.dylib (compatibility version 1.0.0, current version 412.20.3)
    /usr/lib/system/libsystem_networkextension.dylib (compatibility version 1.0.0, current version 1.0.0)
    /usr/lib/system/libsystem_notify.dylib (compatibility version 1.0.0, current version 133.1.1)
    /usr/lib/system/libsystem_platform.dylib (compatibility version 1.0.0, current version 63.0.0)
    /usr/lib/system/libsystem_pthread.dylib (compatibility version 1.0.0, current version 105.10.1)
    /usr/lib/system/libsystem_sandbox.dylib (compatibility version 1.0.0, current version 358.20.5)
    /usr/lib/system/libsystem_secinit.dylib (compatibility version 1.0.0, current version 18.0.0)
    /usr/lib/system/libsystem_stats.dylib (compatibility version 1.0.0, current version 163.30.2)
    /usr/lib/system/libsystem_trace.dylib (compatibility version 1.0.0, current version 72.20.1)
    /usr/lib/system/libunc.dylib (compatibility version 1.0.0, current version 29.0.0)
    /usr/lib/system/libunwind.dylib (compatibility version 1.0.0, current version 35.3.0)
    /usr/lib/system/libxpc.dylib (compatibility version 1.0.0, current version 559.30.1)
```
