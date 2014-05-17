From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: nixos in lxc broken again
Date: Sat, 17 May 2014 20:24:14 +0000
Message-ID: <2681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2681
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to work in systemd 203, but with systemd 212 it seems to be broken:
```
<<< NixOS Stage 2 >>>

booting system configuration /nix/store/z4h4nx5zrkb2kl6qygp1zrkwjrpicqi2-nixos-14.04pre-git
mkdir: cannot create directory '/dev/shm': File exists
running activation script...
setting up /etc...
hwclock: Cannot access the Hardware Clock via any known method.
hwclock: Use the --debug option to see the details of our search for an access method.
starting systemd...
systemd 212 running in system mode. (+PAM -AUDIT -SELINUX +IMA +SYSVINIT -LIBCRYPTSETUP +GCRYPT +ACL +XZ -SECCOMP -APPARMOR)
Detected virtualization 'lxc'.
Detected architecture 'x86-64'.

Welcome to NixOS 14.04pre-git (Baboon)!

No control group support available, not creating root group.
Cannot add dependency job for unit console-getty.service, ignoring: Unit console-getty.service failed to load: No such file or directory.
[  OK  ] Reached target All Network Interfaces.
[  OK  ] Reached target Remote File Systems.
[  OK  ] Reached target Swap.
[  OK  ] Reached target Paths.
Caught <SEGV>, dumped core as pid 306.
Freezing execution.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2681
