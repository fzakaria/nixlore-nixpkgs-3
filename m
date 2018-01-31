From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos tests fails depending on its name
Date: Wed, 31 Jan 2018 13:51:02 +0000
Message-ID: <34393.c361937748@nixpkgs.nixlore.dev>
In-Reply-To: <34393@nixpkgs.nixlore.dev>
References: <34393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34393#issuecomment-361937748
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, at least for me the failure with the long `blah...` name seems to be due to another socket, namely `$builddir/vde1.ctl/ctl`. Since that's shorter than `$builddir/vm-state-machine/monitor` it would make sense a longer name is required to trigger this particular error. But wait, there is more!

> error: cannot bind shell socket: Address already in use

With a right name the monitor and shell socket will be attempted to be created at the same (truncated) path:

```
27614 lstat("/tmp/nix-build-vm-test-run-234567run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-machine/monitor", 0x7fffffffd010) = -1 ENOENT (No such file or directory)
27614 socket(AF_UNIX, SOCK_STREAM, 0)   = 8
27614 ioctl(8, TCGETS, 0x7fffffffce80)  = -1 ENOTTY (Inappropriate ioctl for device)
27614 lseek(8, 0, SEEK_CUR)             = -1 ESPIPE (Illegal seek)
27614 ioctl(8, TCGETS, 0x7fffffffce80)  = -1 ENOTTY (Inappropriate ioctl for device)
27614 lseek(8, 0, SEEK_CUR)             = -1 ESPIPE (Illegal seek)
27614 fcntl(8, F_SETFD, FD_CLOEXEC)     = 0
27614 bind(8, {sa_family=AF_UNIX, sun_path="/tmp/nix-build-vm-test-run-234567run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-mach"}, 110) = 0
27614 listen(8, 1)                      = 0
27614 lstat("/tmp/nix-build-vm-test-run-234567run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-machine/shell", 0x7fffffffd010) = -1 ENOENT (No such file or directory)
27614 socket(AF_UNIX, SOCK_STREAM, 0)   = 9
27614 ioctl(9, TCGETS, 0x7fffffffce80)  = -1 ENOTTY (Inappropriate ioctl for device)
27614 lseek(9, 0, SEEK_CUR)             = -1 ESPIPE (Illegal seek)
27614 ioctl(9, TCGETS, 0x7fffffffce80)  = -1 ENOTTY (Inappropriate ioctl for device)                                                                                                                                
27614 lseek(9, 0, SEEK_CUR)             = -1 ESPIPE (Illegal seek)                                                                                                                                                  
27614 fcntl(9, F_SETFD, FD_CLOEXEC)     = 0                                                                                                                                                                         
27614 bind(9, {sa_family=AF_UNIX, sun_path="/tmp/nix-build-vm-test-run-234567run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-mach"}, 110) = -1 EADDRINUSE (Address already in use)           
```
