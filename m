From: "uneame" <uneame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FAILED: nixos-rebuild -I nixpkgs=/etc/nixos/nixpkgs switch
Date: Fri, 20 Jun 2014 15:33:37 +0000
Message-ID: <3027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3027
X-GitHub-Login: uneame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I try to rebuild my host with my local repository (populate thanks to nixos-checkout) and it always failed on rebuild (nixos-rebuild -I nixokg=/etc/nixos/nixpkgs or nixos-rebuild -I nixos=/etc/nixos/nixpkgs/nixos -I nixokg=/etc/nixos/nixpkgs) on 14,04 or 14,10.

```
[root@host:~]# nixos-rebuild -I nixpkgs=/etc/nixos/nixpkgs switch
...
[qmake[1]: Leaving directory `/tmp/nix-build-sudo-1.8.10p3.drv-0/sudo-1.8.10p3/plugins/group_file'
[q[pmake[1]: Entering directory `/tmp/nix-build-sudo-1.8.10p3.drv-0/sudo-1.8.10p3/plugins/sudoers'
[pbuilding install-dirs
[3s[a/nix/store/ihmkc7z2wqk3bbipfnlh0yjrlfkkgnv6-bash-4.2-p45/bin/bash ../../mkinstalldirs /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/libexec/sudo \
    /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/sbin /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/bin \
    /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/etc /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/share/doc/sudo \
    `echo /var/run/sudo|sed 's,/[^/]*$,,'` \
    `echo /var/db/sudo|sed 's,/[^/]*$,,'`
mkdir /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/sbin
mkdir /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/bin
mkdir /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/etc
mkdir /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/share/doc
mkdir /nix/store/wmf8a6whp3fhqhfnvig0rp3wb4ayl2w0-sudo-1.8.10p3/share/doc/sudo
[q[pbuilding unix-socket.o
    CC unix-socket.o
 17  230M   17 40.1M    0     0   506k      0  0:07:45  0:01:21  0:06:24  399k[3s[a/nix/store/ihmkc7z2wqk3bbipfnlh0yjrlfkkgnv6-bash-4.2-p45/bin/bash ../../install-sh -c -d -O 30002 -G 30000 -m 0711 /var/run/sudo
mkdir: cannot create directory '/var/run/sudo': Permission denied
make[1]: *** [install-dirs] Error 1
make[1]: Leaving directory `/tmp/nix-build-sudo-1.8.10p3.drv-0/sudo-1.8.10p3/plugins/sudoers'
[q[qmake: *** [install] Error 2
[q[q[qbuilder for `/nix/store/z3asj0hpcy1ax8b05p0vg04fhbksnf4y-sudo-1.8.10p3.drv' failed with exit code 2
building path(s) `/nix/store/qnzdww280wfnq9cz0jd2ii96z2681xxm-speex-1.2rc1'
building path(s) `/nix/store/6ikvni7pixqi5xajfbjqm2iwxphcgafi-udev-rules'
cannot build derivation `/nix/store/xdmpjflasxaymwg4mz37kwzxfaxxjn9m-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/g2vd2bdkzl10s13pdljy0jk8qyxfkybs-nixos-14.10.git.e0de0bcM.drv': 1 dependencies couldn't be built
error: build of `/nix/store/g2vd2bdkzl10s13pdljy0jk8qyxfkybs-nixos-14.10.git.e0de0bcM.drv' failed

```

I guess i missing something (running under root credential (sudo -i) from xterm or root from console) because nobody seems to report this problem.
Do you have any clue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3027
