From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix working guest-shutdown
Date: Thu, 09 Aug 2018 20:48:37 +0000
Message-ID: <44836.rc209073958@nixpkgs.nixlore.dev>
In-Reply-To: <44836.rc209064622@nixpkgs.nixlore.dev>
References: <44836@nixpkgs.nixlore.dev> <44836.rc209064622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44836#discussion_r209073958
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -93,6 +93,12 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace ./qga/commands-posix.c \
> +      --replace '"/sbin/shutdown"' '"/run/current-system/sw/bin/shutdown"' \
> +      --replace '"/sbin/hwclock"' '"/run/current-system/sw/bin/hwclock"'
> +  '';
> +

If runnig command `qm agent <vmid> shutdown` (host system Proxmox) an error -
```
{
   "error" : {
      "class" : "GenericError",
      "desc" : "child process has failed to shutdown"
   }
}
```
strace on on the guest system
```
socket(AF_UNIX, SOCK_DGRAM|SOCK_CLOEXEC, 0) = 5
connect(5, {sa_family=AF_UNIX, sun_path="/dev/log"}, 110) = 0
sendto(5, "<14>Aug  9 23:39:10 qemu-ga: inf"..., 70, MSG_NOSIGNAL, NULL, 0) = 70
clone(strace: Process 734 attached
child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fbc4b79b5d0) = 734
[pid   485] wait4(734,  <unfinished ...>
[pid   734] set_robust_list(0x7fbc4b79b5e0, 24) = 0
[pid   734] setsid()                    = 734
[pid   734] openat(AT_FDCWD, "/dev/null", O_RDWR) = 6
[pid   734] dup2(6, 0)                  = 0
[pid   734] close(6)                    = 0
[pid   734] openat(AT_FDCWD, "/dev/null", O_RDWR) = 6
[pid   734] dup2(6, 1)                  = 1
[pid   734] close(6)                    = 0
[pid   734] openat(AT_FDCWD, "/dev/null", O_RDWR) = 6
[pid   734] dup2(6, 2)                  = 2
[pid   734] close(6)                    = 0
[pid   734] execve("/sbin/shutdown", ["shutdown", "-h", "-P", "+0", "hypervisor initiated shutdown"], 0x7ffeff9da0f8 /* 6 vars */) = -1 ENOENT (No such file or directory)
[pid   734] exit_group(1)               = ?
[pid   734] +++ exited with 1 +++
<... wait4 resumed> [{WIFEXITED(s) && WEXITSTATUS(s) == 1}], 0, NULL) = 734
```
By default running command `/sbin/shutdown` - the result is an error.
