From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Fri, 06 Dec 2019 21:31:18 +0000
Message-ID: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After switching from NixOS 19.09 to NixOS master, some programs take 25 seconds to start. I tested two machines with similar xfce configurations. hexchat, filezilla, and tagainijisho exhibit this problem, while other programs start quickly. I initially thought this was a GTK2-specific problem, but tagainijisho is a Qt4 application.

Some forum thread mentioned that removing `~/.cache` might fix this, but it did not help.

I am not sure what is necessary to reproduce this, could someone please check one of those three programs in an xfce environment on NixOS master?

**Additional context**
strace on the hanging program or the user dbus process wasn't especially helpful (tested hexchat below):
```
[pid  7960] socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 5
[pid  7960] fcntl(5, F_GETFL)           = 0x2 (flags O_RDWR)
[pid  7960] fcntl(5, F_SETFL, O_RDWR|O_NONBLOCK) = 0
[pid  7960] connect(5, {sa_family=AF_UNIX, sun_path=@"/tmp/dbus-phFnBq34I2"}, 23) = 0
[pid  7960] getpid()                    = 7960
[pid  7960] geteuid()                   = 1000
[pid  7960] getegid()                   = 1000
[pid  7960] getpid()                    = 7960
[pid  7960] geteuid()                   = 1000
[pid  7960] getegid()                   = 1000
[pid  7960] sendmsg(5, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\0", iov_len=1}], msg_iovlen=1, msg_control=[{cmsg_len=28, cmsg_level=SOL_SOCKET, cmsg_type=SCM_CREDENTIALS, cmsg_data={pid=7960, uid=1000, gid=1000}}], msg_controllen=32, msg_flags=0}, MSG_NOSIGNAL) = 1
[pid  7960] sendto(5, "AUTH\r\n", 6, MSG_NOSIGNAL, NULL, 0) = 6
[pid  7960] recvfrom(5, "REJECTED EXTERNAL\r\n", 4096, 0, NULL, NULL) = 19
[pid  7960] sendto(5, "AUTH EXTERNAL 31303030\r\n", 24, MSG_NOSIGNAL, NULL, 0) = 24
[pid  7960] recvfrom(5, "OK bbb24bbddf4e1903a44ad6ac5deac"..., 4096, 0, NULL, NULL) = 37
[pid  7960] sendto(5, "NEGOTIATE_UNIX_FD\r\n", 19, MSG_NOSIGNAL, NULL, 0) = 19
[pid  7960] recvfrom(5, "AGREE_UNIX_FD\r\n", 4096, 0, NULL, NULL) = 15
[pid  7960] sendto(5, "BEGIN\r\n", 7, MSG_NOSIGNAL, NULL, 0) = 7
[pid  7960] write(8, "\1\0\0\0\0\0\0\0", 8) = 8
[pid  7960] eventfd2(0, EFD_CLOEXEC|EFD_NONBLOCK) = 7
[pid  7960] write(7, "\1\0\0\0\0\0\0\0", 8) = 8
[pid  7960] write(8, "\1\0\0\0\0\0\0\0", 8) = 8
[pid  7960] poll([{fd=7, events=POLLIN}], 1, 25000) = 1 ([{fd=7, revents=POLLIN}])
[pid  7960] read(7, "\1\0\0\0\0\0\0\0", 16) = 8
[pid  7960] poll([{fd=7, events=POLLIN}], 1, 25000

[25 second delay here]

) = 0 (Timeout)
[pid  7960] write(7, "\1\0\0\0\0\0\0\0", 8) = 8
[pid  7960] futex(0x56a9b6fe0190, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid  7960] close(7)                    = 0
[pid  7960] write(8, "\1\0\0\0\0\0\0\0", 8) = 8
[pid  7960] futex(0x71e10774ff58, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid  7960] futex(0x71e10774ff58, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid  7960] statfs("/home/at", {f_type=BTRFS_SUPER_MAGIC, f_bsize=4096, f_blocks=121930241, f_bfree=27698055, f_bavail=27280074, f_files=0, f_ffree=0, f_fsid={val=[3947292915, 3923448825]}, f_namelen=255, f_frsize=4096, f_flags=ST_VALID|ST_NOATIME}) = 0
[pid  7960] futex(0x71e10774ff58, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid  7960] futex(0x71e10774ff58, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid  7960] inotify_init1(IN_CLOEXEC)   = 7
[pid  7960] fcntl(7, F_GETFL)           = 0 (flags O_RDONLY)
[pid  7960] fcntl(7, F_SETFL, O_RDONLY|O_NONBLOCK) = 0
[pid  7960] write(6, "\1\0\0\0\0\0\0\0", 8) = 8
[pid  7961] <... poll resumed>)         = 1 ([{fd=6, revents=POLLIN}])
[pid  7960] write(6, "\1\0\0\0\0\0\0\0", 8 <unfinished ...>
[pid  7961] futex(0x56a9b6feddf0, FUTEX_WAIT_PRIVATE, 2, NULL <unfinished ...>
[pid  7960] <... write resumed>)        = 8
[pid  7960] futex(0x56a9b6feddf0, FUTEX_WAKE_PRIVATE, 1) = 1
[pid  7961] <... futex resumed>)        = 0
[pid  7960] futex(0x71e10774ff58, FUTEX_WAKE_PRIVATE, 2147483647 <unfinished ...>
[pid  7961] read(6,  <unfinished ...>
[pid  7960] <... futex resumed>)        = 0
[pid  7961] <... read resumed>"\2\0\0\0\0\0\0\0", 16) = 8
[pid  7960] inotify_add_watch(7, "/home/at/.config/ibus/bus", IN_MODIFY|IN_ATTRIB|IN_CLOSE_WRITE|IN_MOVED_FROM|IN_MOVED_TO|IN_CREATE|IN_DELETE|IN_DELETE_SELF|IN_MOVE_SELF|IN_UNMOUNT|IN_ONLYDIR <unfinished ...>
[pid  7961] futex(0x56a9b6feddf0, FUTEX_WAKE_PRIVATE, 1) = 0
[pid  7960] <... inotify_add_watch resumed>) = 1
[pid  7961] poll([{fd=6, events=POLLIN}, {fd=7, events=POLLIN}], 2, -1 <unfinished ...>
[pid  7960] openat(AT_FDCWD, "/home/at/.config/ibus/bus/c3d8c17568f042ad8f91297e021fb825-unix-0", O_RDONLY) = 9
[pid  7960] fstat(9, {st_mode=S_IFREG|0640, st_size=168, ...}) = 0
[pid  7960] read(9, "# This file is created by ibus-d"..., 4096) = 168
[pid  7960] read(9, "", 4096)           = 0
[pid  7960] close(9)                    = 0
[pid  7960] kill(2543, 0)               = 0
[pid  7960] mmap(NULL, 8392704, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x71e0f892c000
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87-hardened, NixOS, 20.03.git.4657b9b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
cc @worldofpeace in case you know what is up with dbus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75120
