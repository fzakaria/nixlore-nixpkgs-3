From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build fails with Broken pipe with SSH substitutor because nix-daemon.service lacks ssh in PATH
Date: Tue, 04 Sep 2018 12:07:36 +0000
Message-ID: <46038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46038
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On an 18.03 machine (deployed with NixOps, but that doesn't matter), even with my fix for https://github.com/NixOS/nix/issues/2395, I'm getting
```
$ nix-shell --option extra-substituters 'ssh://root@mymachine.example.com' --run 'stuff'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: dumping very large path (> 256 MiB); this may run out of memory
error: writing to file: Broken pipe
```
### Investigation

`strace`ing the `nix-shell` invocation, I see it comes from the local nix daemon socket:
```
21137 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 3<socket:[37337444]>
...
21137 connect(3<socket:[37337444]>, {sa_family=AF_UNIX, sun_path="/nix/var/nix/daemon-socket/socket"}, 110) = 0
...
21137 read(3<socket:[37337444]>, "ptxc\0\0\0\0\34\0\0\0\0\0\0\0writing to file: Broken pipe\0\0\0\0\1\0\0\0\0\0\0\0", 32768) = 56
```
`strace` on the `nix-daemon`:
```
5785  pipe2([10<pipe:[37478080]>, 11<pipe:[37478080]>], O_CLOEXEC) = 0
5785  pipe2([12<pipe:[37478081]>, 13<pipe:[37478081]>], O_CLOEXEC) = 0
5785  vfork( <unfinished ...>
5788  sched_setaffinity(0, 128, [0, 1, 2, 3]) = 0
5788  rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
5788  close(11<pipe:[37478080]>)        = 0
5788  close(12<pipe:[37478081]>)        = 0
5788  dup2(10<pipe:[37478080]>, 0</dev/null>) = 0<pipe:[37478080]>
5788  dup2(13<pipe:[37478081]>, 1<socket:[31389197]>) = 1<pipe:[37478081]>
5788  execve("/nix/store/q9wkl0gr7svpq71f2nxfx1hxldg1qnhx-nix-2.0.4-custom/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/k4nwvnfgay0vwfn0hm6p7prc69sjmbhw-util-linux-2.31.1-bin/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/920k63py2w97xpfyb5ps9l6wbidvzfjz-coreutils-8.29/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/hlgglqv1vm88frmysq2laifavxjhaf55-findutils-4.6.0/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/iywd02hbirf506q740z0v6zyrvsa9gcf-gnugrep-3.1/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/wkgszaq2dkc4asapcbx6ypd7xdnzad9f-gnused-4.4/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/bin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/q9wkl0gr7svpq71f2nxfx1hxldg1qnhx-nix-2.0.4-custom/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/k4nwvnfgay0vwfn0hm6p7prc69sjmbhw-util-linux-2.31.1-bin/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/920k63py2w97xpfyb5ps9l6wbidvzfjz-coreutils-8.29/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/hlgglqv1vm88frmysq2laifavxjhaf55-findutils-4.6.0/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/iywd02hbirf506q740z0v6zyrvsa9gcf-gnugrep-3.1/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/wkgszaq2dkc4asapcbx6ypd7xdnzad9f-gnused-4.4/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  execve("/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/sbin/ssh", ["ssh", "nix-store-user@mymachine.example.com", "-x", "-a", "nix-store --serve --write"], 0x7ffe1c15c820 /* 10 vars */) = -1 ENOENT (No such file or directory)
5788  write(2<socket:[31389197]>, "error: ", 7) = 7
5788  write(2<socket:[31389197]>, "executing 'nix-store --serve --write' on 'nix-store-user@mymachine.example.com': No such file or directory", 101) = 101
5788  write(2<socket:[31389197]>, "\n", 1) = 1
5788  exit_group(1)                     = ?
5785  <... vfork resumed> )             = 5788
5788  +++ exited with 1 +++
5785  --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=5788, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
5785  close(10<pipe:[37478080]>)        = 0
5785  close(13<pipe:[37478081]>)        = 0
5785  mprotect(0x7fcaa8048000, 32768, PROT_READ|PROT_WRITE) = 0
5785  write(11<pipe:[37478080]>, "\353\235\f9\0\0\0\0\4\2\0\0\0\0\0\0", 16) = -1 EPIPE (Broken pipe)
5785  close(11<pipe:[37478080]>)        = 0
5785  close(12<pipe:[37478081]>)        = 0
5785  kill(5788, SIGKILL)               = 0
```
This is interesting, it look like the `vfork`ed process can't even find an `ssh` binary to `execve` (all its tries end with `ENOENT`) and thus dies.

---

#### Aside

It tries to tell its parent via
```
5788  write(2<socket:[31389197]>, "error: ", 7) = 7
5788  write(2<socket:[31389197]>, "executing 'nix-store --serve --write' on 'nix-store-user@mymachine.example.com': No such file or directory", 101) = 101
```
but since the parent tries to write to the pipe first and gets `EPIPE`, it never reads the error.

I filed this as https://github.com/NixOS/nix/issues/2398.

---

I think the issue here is that `systemctl cat nix-daemon.service` doesn't contain `openssh` on the `PATH`.

This line could have put it in:
https://github.com/NixOS/nixpkgs/blob/261d714222b6a184b41459c6ac74355991ed61de/nixos/modules/services/misc/nix-daemon.nix#L388-L389
but `nix.distributedBuilds` isn't enabled.

My 17.09 `nix-daemon` service somehow had it on the `PATH`, not sure why; `nix.distributedBuilds` wasn't on there either.

### Workaround
```
nix.distributedBuilds = true;
```
(but leaving `nix.buildMachines` at its default `[]`).

### Real solution

In https://github.com/NixOS/nixpkgs/blob/261d714222b6a184b41459c6ac74355991ed61de/nixos/modules/services/misc/nix-daemon.nix#L388-L389

the addition of `config.programs.ssh.package` to the `path` shouldn't be conditional on `cfg.distributedBuilds`.

`nix-daemon` needs SSH also when distributed builds aren't enabled, namely when SSH substituters are used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46038
