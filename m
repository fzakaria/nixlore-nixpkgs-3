From: "andreaippo" <andreaippo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: insync
Date: Sat, 26 Dec 2026 09:52:02 +0000
Message-ID: <576779.c8090145472@nixpkgs.nixlore.dev>
In-Reply-To: <576779@nixpkgs.nixlore.dev>
References: <576779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576779#issuecomment-8090145472
X-GitHub-Login: andreaippo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got this yesterday when trying to rebuild switch:
```
 sudo nixos-rebuild switch

[sudo] password for andrea:

warning: Git tree '/home/andrea/git/personal/nixos-andromeda' is dirty

building the system configuration...

warning: Git tree '/home/andrea/git/personal/nixos-andromeda' is dirty

error: Cannot build '/nix/store/d3wmjdvj3ha194svbyr3fd8l8mxw48q8-insync-pkg-3.9.11.60043.drv'.

Reason: builder failed with exit code 1.

Output paths:

/nix/store/rwyr1w9jng0gaqw946mminq29806w7lp-insync-pkg-3.9.11.60043

Last 25 log lines:

> add_existing=args.add_existing,

> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

> extra_args=args.extra_args)

> ^^^^^^^^^^^^^^^^^^^^^^^^^^^

> File "/nix/store/vby4kyycvhw50mrr5lc45fkrxp6viw1n-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 525, in auto_patchelf

> dependencies += auto_patchelf_file(

> ~~~~~~~~~~~~~~~~~~^

> logger=logger,

> ^^^^^^^^^^^^^^

> ...<7 lines>...

> containing_path=containing_path

> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

> )

> ^

> File "/nix/store/vby4kyycvhw50mrr5lc45fkrxp6viw1n-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 408, in auto_patchelf_file

> subprocess.run(

> ~~~~~~~~~~~~~~^

> ["patchelf", "--set-interpreter", interpreter_path.as_posix(), path.as_posix()] + extra_args,

> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

> check=True)

> ^^^^^^^^^^^

> File "/nix/store/2bxxhskh22nadm3i9hvl32mp8h6rqnpl-python3-3.14.11-env/lib/python3.14/subprocess.py", line 578, in run

> raise CalledProcessError(retcode, process.args,

> output=stdout, stderr=stderr)

> subprocess.CalledProcessError: Command '['patchelf', '--set-interpreter', '/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/ld-linux-x86-64.so.2', '/nix/store/rwyr1w9jng0gaqw946mminq29806w7lp-insync-pkg-3.9.11.60043/lib/insync/PySide2/Qt/libexec/QtWebEngineProcess.debug']' returned non-zero exit status 1.

For full logs, run:

nix log /nix/store/d3wmjdvj3ha194svbyr3fd8l8mxw48q8-insync-pkg-3.9.11.60043.drv

error: Cannot build '/nix/store/gqqqmisz0ar5kli9ri1v706008f4c590-insync-3.9.11.60043.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/a4yi76g7qqnnrdk1wgasmdn29qxznhli-insync-3.9.11.60043

error: Cannot build '/nix/store/hmqcm2n6vk7z5lv6nklm7890c75fcia9-home-manager-path.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/lvfsb5fglx3b01l0rw904fz1r9c5qp67-home-manager-path

error: Cannot build '/nix/store/07raanz8iav2i87di8a4jabv69zd6rap-insync.service.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/1wc0jng8b08fmyw4z4haha73awx9gv0l-insync.service

error: Cannot build '/nix/store/0qk1s6zcpr2f1p86vqxxnk47qhd04bxq-home-manager-generation.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/8zsdc3zgz1bgw1p7a20mk2hbmxvkx1g3-home-manager-generation

error: Cannot build '/nix/store/8sfgqxq6aqcna6y8w6i2f5mny8jzbr3w-user-environment.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/7s0dci7nvjz5vnzbxmr9miwyw7rmsd0z-user-environment

error: Cannot build '/nix/store/6ckk2g2jm9s0jy8q2fz9a294zlvzja9k-etc.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/0jlw382p6lkhf6qc88gjj1lj7m80g8zz-etc

error: Cannot build '/nix/store/5pnb39rr0mwkk08z3zhzcsqxln6gijzj-nixos-system-andromeda-27.05.20261224.cdaea04.drv'.

Reason: 1 dependency failed.

Output paths:

/nix/store/5avwsr0nq4l2h0ns63h33353jk0a08j8-nixos-system-andromeda-27.05.20261224.cdaea04

Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/andrea/git/personal/nixos-andromeda#nixosConfigurations."andromeda".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
I wonder if it's the same?
