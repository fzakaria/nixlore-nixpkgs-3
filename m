From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Sat, 03 Oct 2015 10:58:42 +0000
Message-ID: <10181.c145236735@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145236735
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW one can use ftrace to see which processes are still using 32-bit syscalls. E.g. on a native 32-bit VM:

```
echo 1 > /sys/kernel/debug/tracing/events/syscalls/sys_enter_getdents/enable
```

(On 32-bit-on-64-bit this step is likely different.)

And then to view the trace log:

```
cat /sys/kernel/debug/tracing/trace
```

Which for me shows at least these (related to the `kbd`/`initial-keymap` issue that was discussed on IRC several days ago, not related to `vde2`):

```
      pkg-config-27510 [000] ....  1312.381830: sys_getdents(fd: 3, dirent: 80d7824, count: 8000)
     dbus-daemon-399   [000] ....  1314.941384: sys_getdents(fd: d, dirent: 885cc34, count: 8000)
        loadkeys-31540 [001] ....  1340.529878: sys_getdents(fd: 3, dirent: 804b184, count: 8000)
```

(Since `pkg-config` is in the list, I'm betting the `libseccomp` failures are related to 64-bit inodes as well.)

Also this might not work for `stat` and maybe other syscalls, since glibc may be calling the 64-bit syscall but manually doing a translation to the 32-bit structure.
