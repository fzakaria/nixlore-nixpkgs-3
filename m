From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Sun, 01 Jan 2023 11:56:36 +0000
Message-ID: <73404.c1368423880@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1368423880
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try to wrap up this mess. As far as I can tell there are at least five different issues being reported in this thread:

- [X] The initial issue (errors mentioning a "Read-only filesystem") was caused by using the CWD as a temporary directory, and was fixed by https://github.com/NixOS/nixpkgs/pull/73780 several releases ago.
- [X] Errors of the form `mktemp: failed to create directory via template ‘/mnt/tmp.kYftcsVwDN/initrd-secrets.XXXXXXXXXX’: No such file or directory` were caused by nixos-enter inheriting TMPDIR as-is without stripping the `/mnt` prefix. This was fixed in 22.05 by [`1783cfd` (#150408)](https://github.com/NixOS/nixpkgs/pull/150408/commits/1783cfde53a58b1fa38449e47f45dd65091de7ae).
- [X] Errors of the form `mktemp: failed to create directory via template ‘/tmp/...’: No such file or directory` were caused by a missing `/tmp` directory under the mount point (https://github.com/NixOS/nixpkgs/issues/39140), which was fixed in https://github.com/NixOS/nixpkgs/pull/80769 and https://github.com/NixOS/nixpkgs/pull/199425 (**this was just merged**, the **workaround** is `sudo mkdir -p /mnt/tmp`).
- [x] Errors of the form `cp: cannot stat /mnt/...` are caused by using relative paths in your `boot.initrd.secrets` configuration, which are evaluated outside the chroot and used inside the chroot. I'm not sure how to fix this, but it needs its own issue. @rnhmjoj could you create it please? In the meantime, the **workaround** for this (and possibly other issues) is `sudo mkdir -p /mnt/mnt && sudo mount --bind /mnt /mnt/mnt`.
- [X] https://discourse.nixos.org/t/nixos-21-05-installation-failed-installing-from-an-existing-distro/13627/3 points to a different issue (https://github.com/NixOS/nixpkgs/issues/126141), which is now closed.

As the bulk of the issue seems to be resolved, I'm going to close this issue (but leave it pinned because it might still contain helpful workarounds).

**If you encounter a problem that's not listed here, please open a new issue.**

I will try to add `boot.initrd.secrets` to the installer test. EDIT: https://github.com/NixOS/nixpkgs/pull/208643
