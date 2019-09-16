From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing dependencies for protonvpn-cli
Date: Mon, 16 Sep 2019 10:45:22 +0000
Message-ID: <68888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68888
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

missing dependencies for `protonvpn-cli`

**To Reproduce**

python

```
[thedavidmeister@nixos:~]$ protonvpn-cli -f
which: no python in (/home/thedavidmeister/bin:/run/wrappers/bin:/home/thedavidmeister/.nix-profile/bin:/etc/profile
which: no python3 in (/home/thedavidmeister/bin:/run/wrappers/bin:/home/thedavidmeister/.nix-profile/bin:/etc/profil
which: no python2 in (/home/thedavidmeister/bin:/run/wrappers/bin:/home/thedavidmeister/.nix-profile/bin:/etc/profil
[!] Error: python is not installed. Install `python` package to continue.
```

dialog 

```
[thedavidmeister@nixos:~]$ nix-shell -p python --run 'protonvpn-cli -f'
which: no dialog in (/nix/store/s9l4454hlkrbj5fd5yv1dr9xz1daqswj-bash-interactive-4.4-p23/bin:/nix/store/mg1cawlixq115yxi587v9fkm32iihfjy-patchelf-0.9/bin:/nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin:/nix/store/pcs8pq4a5rkym1hzibqz7da45fxkmig7-gcc-8.3.0/bin:/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin/bin:/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31/bin:/nix/store/2bpw0hyy0abx4mprfy549bfgv4vvh55q-binutils-wrapper-2.31.1/bin:/nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin:/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin/bin:/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31/bin:/nix/store/0hk0wj90hbhp27gsqrn38v0jp0n66ri4-python-2.7.16/bin:/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31/bin:/nix/store/c1hxs79rxi59bdbvahhcw9wc0wqw2s82-findutils-4.7.0/bin:/nix/store/jrl5xnrqgycs2qqlrzcmgmdvs800pva3-diffutils-3.7/bin:/nix/store/5pwj1q9zbs89xv9wlmp554p4fixz9im4-gnused-4.7/bin:/nix/store/6zcfsp4rkn7pyc04zy0jww3p5lfhvvh4-gnugrep-3.3/bin:/nix/store/99xkqxwnarz307385dv7yafdhzszyfk6-gawk-5.0.1/bin:/nix/store/a66s8hzy6w34dlh6ahgfdwaiglpcny65-gnutar-1.32/bin:/nix/store/sgganmpm2bbnqmgz35hrgp4d0cvml6ir-gzip-1.10/bin:/nix/store/440vkrx6mf7v4j4z88vjcp6pavk05lig-bzip2-1.0.6.0.1-bin/bin:/nix/store/hjv8xh2cdyv8c6maj1ds7yvli0i4gpq1-gnumake-4.2.1/bin:/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin:/nix/store/ndz0q353zxnigsxzkpcdz1r4zvn5alhi-patch-2.7.6/bin:/nix/store/jryr8hdk55jrmmicyz5j9shyvzqydfk8-xz-5.2.4-bin/bin:/home/thedavidmeister/bin:/run/wrappers/bin:/home/thedavidmeister/.nix-profile/bin:/etc/profiles/per-user/thedavidmeister/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
[!] Error: dialog is not installed. Install `dialog` package to continue.
```

wget

```
[thedavidmeister@nixos:~]$ nix-shell -p python -p dialog --run 'protonvpn-cli -f'
which: no wget in (/nix/store/s9l4454hlkrbj5fd5yv1dr9xz1daqswj-bash-interactive-4.4-p23/bin:/nix/store/mg1cawlixq115yxi587v9fkm32iihfjy-patchelf-0.9/bin:/nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin:/nix/store/pcs8pq4a5rkym1hzibqz7da45fxkmig7-gcc-8.3.0/bin:/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin/bin:/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31/bin:/nix/store/2bpw0hyy0abx4mprfy549bfgv4vvh55q-binutils-wrapper-2.31.1/bin:/nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin:/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin/bin:/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31/bin:/nix/store/0hk0wj90hbhp27gsqrn38v0jp0n66ri4-python-2.7.16/bin:/nix/store/kffak7bvnxbfi78n1jnnf405mc049xsy-dialog-1.3-20190211/bin:/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31/bin:/nix/store/c1hxs79rxi59bdbvahhcw9wc0wqw2s82-findutils-4.7.0/bin:/nix/store/jrl5xnrqgycs2qqlrzcmgmdvs800pva3-diffutils-3.7/bin:/nix/store/5pwj1q9zbs89xv9wlmp554p4fixz9im4-gnused-4.7/bin:/nix/store/6zcfsp4rkn7pyc04zy0jww3p5lfhvvh4-gnugrep-3.3/bin:/nix/store/99xkqxwnarz307385dv7yafdhzszyfk6-gawk-5.0.1/bin:/nix/store/a66s8hzy6w34dlh6ahgfdwaiglpcny65-gnutar-1.32/bin:/nix/store/sgganmpm2bbnqmgz35hrgp4d0cvml6ir-gzip-1.10/bin:/nix/store/440vkrx6mf7v4j4z88vjcp6pavk05lig-bzip2-1.0.6.0.1-bin/bin:/nix/store/hjv8xh2cdyv8c6maj1ds7yvli0i4gpq1-gnumake-4.2.1/bin:/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin:/nix/store/ndz0q353zxnigsxzkpcdz1r4zvn5alhi-patch-2.7.6/bin:/nix/store/jryr8hdk55jrmmicyz5j9shyvzqydfk8-xz-5.2.4-bin/bin:/home/thedavidmeister/bin:/run/wrappers/bin:/home/thedavidmeister/.nix-profile/bin:/etc/profiles/per-user/thedavidmeister/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
[!] Error: wget is not installed. Install `wget` package to continue.
```

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68888
