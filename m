From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOs from another OS: Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Date: Mon, 10 Sep 2018 08:37:18 +0000
Message-ID: <46098.c419833074@nixpkgs.nixlore.dev>
In-Reply-To: <46098@nixpkgs.nixlore.dev>
References: <46098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46098#issuecomment-419833074
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I think you are right dezgeg, I get an error on the following line:

    renameat2(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", AT_FDCWD, "/mnt/boot/loader/loader.conf", RENAME_NOREPLACE) = -1 EINVAL (Invalid argument)

There are also a few other errors, I don't know if they are relevant:

    openat(AT_FDCWD, "/mnt/boot/loader", O_WRONLY|O_DIRECTORY|O_CLOEXEC|O_TMPFILE) = -1 EOPNOTSUPP (Operation not supported)

 Here are the last lines:

```
writev(2, [{"Copied \"/nix/store/rx76y57vl69yn"..., 142}, {"\n", 1}], 2Copied "/nix/store/rx76y57vl69ynnig325pid8jb0466298-systemd-239/lib/systemd/boot/efi/systemd-bootx64.efi" to "/mnt/boot/EFI/BOOT/BOOTX64.EFI".
) = 143
close(5)                                = 0
close(4)                                = 0
getdents(3, /* 0 entries */, 32768)     = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/machine-id", O_RDONLY|O_NOCTTY|O_CLOEXEC) = 3
read(3, "2bc0d4ded94e421c81a6a4963d213213"..., 38) = 33
read(3, "", 5)                          = 0
close(3)                                = 0
access("/mnt/boot/loader/loader.conf", F_OK) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/mnt/boot/loader", O_WRONLY|O_DIRECTORY|O_CLOEXEC|O_TMPFILE) = -1 EOPNOTSUPP (Operation not supported)
getrandom("\212\251\243$\374d>\326", 8, GRND_NONBLOCK) = 8
openat(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", O_WRONLY|O_CREAT|O_EXCL|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC, 0640) = 3
fcntl(3, F_GETFL)                       = 0x28001 (flags O_WRONLY|O_LARGEFILE|O_NOFOLLOW)
fstat(3, {st_mode=S_IFREG|0755, st_size=0, ...}) = 0
write(3, "#timeout 3\n#console-mode keep\nde"..., 73) = 73
fsync(3)                                = 0
fstat(3, {st_mode=S_IFREG|0755, st_size=73, ...}) = 0
openat(AT_FDCWD, "/proc/self/fd/", O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_PATH) = 4
readlinkat(4, "3", "/mnt/boot/loader/.#loader.confa8"..., 99) = 46
close(4)                                = 0
openat(AT_FDCWD, "/mnt/boot/loader", O_RDONLY|O_DIRECTORY|O_CLOEXEC) = 4
fsync(4)                                = 0
close(4)                                = 0
renameat2(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", AT_FDCWD, "/mnt/boot/loader/loader.conf", RENAME_NOREPLACE) = -1 EINVAL (Invalid argument)
newfstatat(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", {st_mode=S_IFREG|0755, st_size=73, ...}, AT_SYMLINK_NOFOLLOW) = 0
linkat(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", AT_FDCWD, "/mnt/boot/loader/loader.conf", 0) = -1 EPERM (Operation not permitted)
writev(2, [{"Failed to move \"/mnt/boot/loader"..., 81}, {"\n", 1}], 2Failed to move "/mnt/boot/loader/loader.conf" into place: Operation not permitted
) = 82
close(3)                                = 0
unlink("/mnt/boot/loader/.#loader.confa89a3a42cf46e36d") = 0
umask(022)                              = 02
exit_group(1)                           = ?
```
