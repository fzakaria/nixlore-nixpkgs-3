From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Sun, 06 Dec 2015 08:28:37 +0000
Message-ID: <11480.c162286569@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162286569
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone on IRC #systemd told me that my error message indicates the absence of systemd in the user session. He also told me that `pam_systemd` might be the cause.

```
$ grep pam_systemd /etc/pam.d/*
/etc/pam.d/gdm:session  optional       /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
/etc/pam.d/gdm-autologin:session  optional       /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
/etc/pam.d/gdm-launch-environment:session  optional       /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
/etc/pam.d/gdm-password:session  optional       /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
/etc/pam.d/login:session optional /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
/etc/pam.d/sshd:session optional /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
/etc/pam.d/systemd-user:session optional /nix/store/jnzaa18j5sqnqdxd0m13fz2sj5rl01f2-systemd-227/lib/security/pam_systemd.so
```
