From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `xrandr` omits a detected Xorg display output
Date: Sun, 17 Nov 2019 00:45:46 +0000
Message-ID: <73527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73527
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`/var/lib/Xorg.0.log` lists a display output that is then unavailable to `xrandr`.
There are:

1. The `X.0.log`: [X.0.log](https://github.com/NixOS/nixpkgs/files/3855102/X.0.log)
2. The log of `xtrace xrandr`: [X.0.xrandr.xtrace.log](https://github.com/NixOS/nixpkgs/files/3855103/X.0.xrandr.xtrace.log)

The Xorg's log lists two available outputs:
```
[    14.187] (II) modeset(0): EDID for output LVDS-1
[    14.187] (II) modeset(0): Manufacturer: AUO  Model: 11ed  Serial#: 0
[    14.187] (II) modeset(0): Year: 2012  Week: 0
...
[    14.573] (II) modeset(G0): EDID for output DP-1-2
[    14.573] (II) modeset(G0): Manufacturer: GSM  Model: 587a  Serial#: 86550
[    14.573] (II) modeset(G0): Year: 2012  Week: 2
[    14.573] (II) modeset(G0): EDID Version: 1.3
[    14.573] (II) modeset(G0): Digital Display Input
[    14.573] (II) modeset(G0): Max Image Size [cm]: horiz.: 51  vert.: 29
```
..however, `xrandr` only has the LVDS-1:
```
$ xrandr
Screen 0: minimum 320 x 200, current 1920 x 1080, maximum 16384 x 16384
LVDS-1 connected primary 1920x1080+0+0 (normal left inverted right x axis y axis) 344mm x 193mm
   1920x1080     60.02*+  60.01    59.97    59.96    50.03    59.93  

...long list of display modes..

VGA-1 disconnected (normal left inverted right x axis y axis)
```
The `xtrace` indeed seems to query just two outputs:
```
$ xtrace -d :0 xrandr | ag --color output=
No display name to create specified, trying :9
Got connection from unknown(local)
000:<:0016: 12: RANDR-Request(140,9): GetOutputInfo output=0x000000e1 config-timestamp=0x000035ee
000:>:0019:32: Reply to GetOutputPrimary: output=0x000000e1
000:<:001a: 12: RANDR-Request(140,9): GetOutputInfo output=0x000000e2 config-timestamp=0x000035ee
000:>:001b:32: Reply to GetOutputPrimary: output=0x000000e1
```
**To Reproduce**

0. Hardware: Thinkpad W530.
1. Nixpkgs `master` commit `72515c590e91c02ebbf65044b52c6414008ece4d`
2. rebuild-switch
3. run `xrandr` under a new Xorg session.

**Expected behavior**
`xrandr` should list the display output that's listed as detected by Xorg.

**Additional context**
Component versions:
- `Xorg` version `1.20.5`
- `xrandr` version `1.5.0`
```
deepfire@andromedae:~$ ls -l `which Xorg`
lrwxrwxrwx 1 root root 71 Jan  1  1970 /run/current-system/sw/bin/Xorg -> /nix/store/70w4whgr85bcf3qga2fvs8fjpbcdlzjd-xorg-server-1.20.5/bin/Xorg
deepfire@andromedae:~$ ls -l `which xrandr`
lrwxrwxrwx 1 root root 67 Jan  1  1970 /run/current-system/sw/bin/xrandr -> /nix/store/hv4dw3j7ivls0nf4qnvf3yhgm9iaff79-xrandr-1.5.0/bin/xrandr
deepfire@andromedae:~$ ldd /run/current-system/sw/bin/xrandr
	linux-vdso.so.1 (0x00007ffc810c6000)
	libXrandr.so.2 => /nix/store/n98q22bgp2i85aflnzaz415wljwz2gav-libXrandr-1.5.2/lib/libXrandr.so.2 (0x00007f4a61b3c000)
	libXrender.so.1 => /nix/store/hvapjvvqvnq97gc08hx2sljlasv8s4j9-libXrender-0.9.10/lib/libXrender.so.1 (0x00007f4a61b2f000)
	libX11.so.6 => /nix/store/ifdgw0wblga8ip7v42f5139hqxvldsdx-libX11-1.6.8/lib/libX11.so.6 (0x00007f4a619ec000)
	libm.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libm.so.6 (0x00007f4a61856000)
	libc.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libc.so.6 (0x00007f4a616a0000)
	libXext.so.6 => /nix/store/s820mqjrsxxlkbk2z5wg4d491pn6dpcq-libXext-1.3.4/lib/libXext.so.6 (0x00007f4a61689000)
	libxcb.so.1 => /nix/store/v3pb5py9c36hgafxyf3hl7c9cr4c2w9r-libxcb-1.13.1/lib/libxcb.so.1 (0x00007f4a6165e000)
	libdl.so.2 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libdl.so.2 (0x00007f4a61659000)
	/nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f4a61b4b000)
	libXau.so.6 => /nix/store/0nqmic4lvhxxbr9535k8y1imi9qdggsc-libXau-1.0.9/lib/libXau.so.6 (0x00007f4a61654000)
	libXdmcp.so.6 => /nix/store/2xr7xy7hpjs0gmzkswc7j4qcq965x2jw-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007f4a6164a000)
deepfire@andromedae:~$ ldd /run/current-system/sw/bin/Xorg 
	linux-vdso.so.1 (0x00007ffdc5930000)
	libdbus-1.so.3 => /nix/store/y2irx4ldvz8c6823skr37rw8ywidwz2a-dbus-1.12.16-lib/lib/libdbus-1.so.3 (0x00007f81d0300000)
	libudev.so.1 => /nix/store/6838l6w2nkcnyrf8ygs4m5d0kjqxz655-systemd-243-lib/lib/libudev.so.1 (0x00007f81d02cf000)
	libcrypto.so.1.1 => /nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib/libcrypto.so.1.1 (0x00007f81cffe6000)
	libdl.so.2 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libdl.so.2 (0x00007f81cffe1000)
	libunwind.so.8 => /nix/store/gc44rrgghsbqllvrbijmwdlgisk4h87i-libunwind-1.3.1/lib/libunwind.so.8 (0x00007f81cffc5000)
	libpciaccess.so.0 => /nix/store/wypasn6yk31x314hgyvn0gbvsaayh4rq-libpciaccess-0.16/lib/libpciaccess.so.0 (0x00007f81cffb9000)
	libdrm.so.2 => /nix/store/vznfqlf1aj5442mp7fqlm2xzlddziawn-libdrm-2.4.100/lib/libdrm.so.2 (0x00007f81cffa4000)
	libpixman-1.so.0 => /nix/store/f26059p6lh5gq97wq6kbnbp6m3bn2k6v-pixman-0.38.4/lib/libpixman-1.so.0 (0x00007f81cfef9000)
	libXfont2.so.2 => /nix/store/wdw5gijmbsswr1racvm0qd4ivxdy9gpy-libXfont2-2.0.4/lib/libXfont2.so.2 (0x00007f81cfebe000)
	libXau.so.6 => /nix/store/0nqmic4lvhxxbr9535k8y1imi9qdggsc-libXau-1.0.9/lib/libXau.so.6 (0x00007f81cfeb9000)
	libsystemd.so.0 => /nix/store/6838l6w2nkcnyrf8ygs4m5d0kjqxz655-systemd-243-lib/lib/libsystemd.so.0 (0x00007f81cfdfd000)
	libxshmfence.so.1 => /nix/store/999z8n99vd5847jcaw9kc9hawmspkac5-libxshmfence-1.3/lib/libxshmfence.so.1 (0x00007f81cfdf8000)
	libXdmcp.so.6 => /nix/store/2xr7xy7hpjs0gmzkswc7j4qcq965x2jw-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007f81cfdf0000)
	libm.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libm.so.6 (0x00007f81cfc5a000)
	libpthread.so.0 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libpthread.so.0 (0x00007f81cfc39000)
	libc.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libc.so.6 (0x00007f81cfa83000)
	librt.so.1 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/librt.so.1 (0x00007f81cfa77000)
	/nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f81d0356000)
	libgcc_s.so.1 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libgcc_s.so.1 (0x00007f81cf861000)
	liblzma.so.5 => /nix/store/pnrb2zqwbmp3njbcx0z38hnr1h06rjh7-xz-5.2.4/lib/liblzma.so.5 (0x00007f81cf837000)
	libfontenc.so.1 => /nix/store/xjz6jqf2w06nd4dvczf4gkv5vknaz4yv-libfontenc-1.1.4/lib/libfontenc.so.1 (0x00007f81cf82b000)
	libfreetype.so.6 => /nix/store/33nb9sp7whwzvr097avk3dmyw8vjsnrj-freetype-2.10.1/lib/libfreetype.so.6 (0x00007f81cf76b000)
	libbz2.so.1 => /nix/store/fhr01yfcrf78q8rv63gwd20syhal59ll-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007f81cf758000)
	libpng16.so.16 => /nix/store/mg35w3475qm3lbbry5yhdpcjq1xpd9cd-libpng-apng-1.6.37/lib/libpng16.so.16 (0x00007f81cf71f000)
	libz.so.1 => /nix/store/cg9l4lrvfc9azjsdzgfaxkcbfsmyyzmg-zlib-1.2.11/lib/libz.so.1 (0x00007f81cf700000)
	liblz4.so.1 => /nix/store/acckfpvz5x0bcbn98qfb7n36zaab7s20-lz4-1.9.1/lib/liblz4.so.1 (0x00007f81cf6ca000)
	libcap.so.2 => /nix/store/va2c9pvmzh4rfv95hcaqa9d4lky42zs2-libcap-2.27-lib/lib/libcap.so.2 (0x00007f81cf6c3000)
	libgcrypt.so.20 => /nix/store/0p4mj4f1v26j9dwh9fcdm4qshici135x-libgcrypt-1.8.5/lib/libgcrypt.so.20 (0x00007f81cf5a4000)
	libgpg-error.so.0 => /nix/store/9n6g04fkw627kyq16m1l2pivxdymjlv0-libgpg-error-1.36/lib/libgpg-error.so.0 (0x00007f81cf580000)
```
**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03.git.7831b15 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/home/deepfire/nixpkgs`
```
Note: disregard the reported commit difference, it's one small commit away from  `72515c590e91c02ebbf65044b52c6414008ece4d`:
```
 git diff --stat 72515c590e91c02ebbf65044b52c6414008ece4d HEAD
 pkgs/desktops/gnome-3/extensions/wsmatrix.nix | 35 +++++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 36 insertions(+)
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73527
