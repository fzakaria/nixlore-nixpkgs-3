From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv doesn't install make
Date: Wed, 27 Jul 2016 06:41:11 +0000
Message-ID: <17293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17293
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My running system doesn't have `make` in PATH although I've installed `stdenv`.
### Steps to reproduce
```
  environment.systemPackages = with pkgs; [
        stdenv
  ];
```
I have no ad-hoc packages installed. I add stdenv to environment.systemPackages and `nixos-rebuild switch`, then test by typing `make` in the shell and see that it doesn't work.
## Technical details
- System: 16.03.1151.e8395ec (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1151.e8395ec
## Debug data
```
$ nix-shell --pure -p stdenv

[nix-shell:~]$ make
make: *** No targets specified and no makefile found.  Stop.
```
```
$ nix-shell --pure -p hello -A stdenv

[nix-shell:~]$ make
bash: make: command not found
```
```
$ echo $PATH
/home/user/bin:/var/setuid-wrappers:/home/user/.nix-profile/bin:/home/user/.nix-profile/sbin:/home/user/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec
```
```
$ nix-store -q --references $(nix-build --no-out-link "<nixpkgs>" -A stdenv)
/nix/store/w8vzn0lsahbd9sfh0v30x65qwq6xrpa8-coreutils-8.25
/nix/store/0c80aywsq3kxifpp10mgm4a4rn7dkny1-diffutils-3.3
/nix/store/17h0mw5sipbvg70hdsn8i5mai4619l8c-move-docs.sh
/nix/store/25lv2pv9c6nlzcxhh4kcln406rnh991q-gnused-4.2.2
/nix/store/5hzb6zwq8xls6ny9pzg8h8rmp0p903y1-strip.sh
/nix/store/6w0wrgc9yvzk0lncc6wxpdixdmqspp3f-xz-5.2.2
/nix/store/78i3ia55aq3hbb5gjyz7mmarnb8q1xkk-gzip-1.6
/nix/store/7ps94j28m8jgrb4za09gckl37my915v1-patch-shebangs.sh
/nix/store/89pbrd7mgdd7dz7a0f85qb5l4i6hb8nf-patch-2.7.5
/nix/store/9srabrkss2srkghmss1cq2wcwpp4d3nk-patchelf-0.9
/nix/store/a92kz10cwkpa91k5239inl3fd61zp5dh-move-lib64.sh
/nix/store/dp6c8mcsashywfkppdzic3l1qz4n9paq-gnugrep-2.22
/nix/store/i7hx6w6zy3bv53f2xm1r23ya8qbzn4is-bash-4.3-p42
/nix/store/iwa35vp5b9rg5jlpxplivl2dhy5spxza-set-source-date-epoch-to-latest.sh
/nix/store/j0iqb8qz273xw7xynlx25s0zbr7y2853-gnutar-1.28
/nix/store/l65knk24c08q0lwdcf0yyh7x6l5shhqj-findutils-4.4.2
/nix/store/m0pbxxvs7zz4ixk4sxyq9shwazpd3kwq-gcc-wrapper-5.3.0
/nix/store/raza8n6f2d65njscffjaj2sgm3j0s5ys-gawk-4.1.3
/nix/store/rm9fycfaprdr0zmkssmb5rg1g59w82lp-bzip2-1.0.6
/nix/store/x6x1fl9qz7ss4f3l6csxvgryyvh5gz1z-gnumake-4.1
/nix/store/z2i4zh64b1ki9zxis5zgf7adddw8pad3-paxctl-0.9
/nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-move-sbin.sh
/nix/store/zr8kv6m6565y3l7dc8rcc2cvwfmlv92v-compress-man-pages.sh
```
```
# nix-channel --list
nixos https://nixos.org/channels/nixos-16.03-small
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17293
