From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build fails with Broken pipe with SSH substitutor because nix-daemon.service lacks ssh in PATH
Date: Tue, 14 Jan 2020 05:22:35 +0000
Message-ID: <46038.c574006931@nixpkgs.nixlore.dev>
In-Reply-To: <46038@nixpkgs.nixlore.dev>
References: <46038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46038#issuecomment-574006931
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same issue with ssh-serve only. Not sure if due to missing `ssh`.
strace: https://gist.github.com/tbenst/0a707ca31c64a8e3203100febb3ce6f8

```
> strace -o strace.txt nix-shell --substituters 'ssh://nix-ssh@lensman' shell.nix
[...]
write(11, "/nix/store/cis5rcj9qvm94wq7ch500"..., 57) = 57
fcntl(11, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(11, F_SETLKW, {l_type=F_WRLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
write(11, "/nix/store/fzcgw3ljsnzgzqg9m1dr7"..., 64) = 64
fcntl(11, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
fcntl(6, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=124, l_len=1}) = 0
select(10, [9], NULL, NULL, NULL)       = 1 (in [9])
read(9, "", 4096)                       = 0
write(2, "writing to file: Broken pipe\n", 29) = 29
pipe2([13, 14], O_CLOEXEC)              = 0
clone(child_stack=0x7f9250ff8af0, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0x7f9250ff99d0, tls=0x7f9250ff9700, child_tidptr=0x7f9250ff99d0) = 3812
futex(0x7f9250ff99d0, FUTEX_WAIT, 3812, NULL) = 0
close(13)                               = 0
close(9)                                = 0
pipe2([9, 13], O_CLOEXEC)               = 0
clone(child_stack=0x7f9250ff8af0, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0x7f9250ff99d0, tls=0x7f9250ff9700, child_tidptr=0x7f9250ff99d0) = 3813
close(9)                                = 0
write(2, "cannot build derivation '/nix/st"..., 126) = 126
```
