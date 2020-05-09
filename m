From: "rhogenson" <rhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-open works on magnet links in terminal, fails from chrome
Date: Sat, 09 May 2020 14:35:15 +0000
Message-ID: <87393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87393
X-GitHub-Login: rhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I managed to figure out xdg-utils and mime types enough to get xdg-open to open transmission-gtk.desktop for magnet links when run manually in the terminal: e.g. xdg-open 'magnet:\<link redacted\>' works properly and opens transmission.

However, if I click a magnet link from in chrome (also fails in firefox), transmission doesn't start, and I get these errors in the syslog:
```
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/6yrlycwcnxlgg6bkhq4jvwmahyrj00id-gtk+3-3.24.17/lib/libgtk-3.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/8klkclycx64w8vraixj5id7vcygiwnpz-cairo-1.16.0/lib/libcairo.so.2)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/g09yss3l815yl2iaahrahg2m7dhvdd7k-glib-2.64.1/lib/libgio-2.0.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/g09yss3l815yl2iaahrahg2m7dhvdd7k-glib-2.64.1/lib/libglib-2.0.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/r1rzz627zhj6nwiwjkp7nqkmz5ksqfw6-wayland-1.18.0/lib/libwayland-client.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/r1rzz627zhj6nwiwjkp7nqkmz5ksqfw6-wayland-1.18.0/lib/libwayland-cursor.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/s4xy6pk1w933ppcvw0ag30wikavd24p6-pixman-0.38.4/lib/libpixman-1.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/6w00bxi00xmz3zvgn9y08ln3k6803k9y-libpng-apng-1.6.37/lib/libpng16.so.16)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.30' not found (required by /nix/store/kg07cpar782ars4j8nz5i1bad0hcc6r4-libselinux-2.9/lib/libselinux.so.1)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/ayiw7kk6gy65vlg7fv9qkb44wmyac3z7-systemd-245.3-lib/lib/libsystemd.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.30' not found (required by /nix/store/ayiw7kk6gy65vlg7fv9qkb44wmyac3z7-systemd-245.3-lib/lib/libsystemd.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/6yrlycwcnxlgg6bkhq4jvwmahyrj00id-gtk+3-3.24.17/lib/libgtk-3.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/8klkclycx64w8vraixj5id7vcygiwnpz-cairo-1.16.0/lib/libcairo.so.2)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/g09yss3l815yl2iaahrahg2m7dhvdd7k-glib-2.64.1/lib/libgio-2.0.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/g09yss3l815yl2iaahrahg2m7dhvdd7k-glib-2.64.1/lib/libglib-2.0.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/r1rzz627zhj6nwiwjkp7nqkmz5ksqfw6-wayland-1.18.0/lib/libwayland-client.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/r1rzz627zhj6nwiwjkp7nqkmz5ksqfw6-wayland-1.18.0/lib/libwayland-cursor.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/s4xy6pk1w933ppcvw0ag30wikavd24p6-pixman-0.38.4/lib/libpixman-1.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/6w00bxi00xmz3zvgn9y08ln3k6803k9y-libpng-apng-1.6.37/lib/libpng16.so.16)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.30' not found (required by /nix/store/kg07cpar782ars4j8nz5i1bad0hcc6r4-libselinux-2.9/lib/libselinux.so.1)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.28' not found (required by /nix/store/ayiw7kk6gy65vlg7fv9qkb44wmyac3z7-systemd-245.3-lib/lib/libsystemd.so.0)
May 09 07:28:59 desk xmonad[2905]: /home/rose/.nix-profile/bin/transmission-gtk: /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: version `GLIBC_2.30' not found (required by /nix/store/ayiw7kk6gy65vlg7fv9qkb44wmyac3z7-systemd-245.3-lib/lib/libsystemd.so.0)
May 09 07:28:59 desk xmonad[2905]: /nix/store/z4y0cmj0xz1ii3y0r7wr30yyhgp1x0cp-xdg-utils-1.1.3/bin/xdg-open: line 882: x-www-browser: command not found
```
**To Reproduce**
Steps to reproduce the behavior:
1. click a magnet link in chrome

**Expected behavior**
I expect transmission-gtk to open and handle the link.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87393
