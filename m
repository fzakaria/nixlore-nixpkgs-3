From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Mon, 13 Apr 2020 22:10:29 +0000
Message-ID: <84292.c613122316@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-613122316
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this changes one can use `nix-shell maintainers/scripts/update.nix --argstr path xfce` to update the Xfce packages in nixpkgs.

Besides changing the nix expressions, it will output the file `update-git-commits.txt` with information about the available versions upstream, and the git commands to commit the changes.

`$ cat update-git-commits.txt`
```
# exo-0.12.8
# garcon-0.6.4
# Listing tags for garcon at git://git.xfce.org/xfce/garcon
# Listing tags for exo at git://git.xfce.org/xfce/exo
#	found garcon version: garcon-0.1.0
#	found garcon version: garcon-0.1.1
#	found garcon version: garcon-0.1.10
#	found garcon version: garcon-0.1.11
#	found garcon version: garcon-0.1.12
#	found garcon version: garcon-0.1.2
#	found garcon version: garcon-0.1.3
#	found garcon version: garcon-0.1.4
#	found garcon version: garcon-0.1.5
#	found garcon version: garcon-0.1.6
#	found garcon version: garcon-0.1.7
#	found garcon version: garcon-0.1.8
#	found garcon version: garcon-0.1.9
#	found garcon version: garcon-0.2.0
#	found garcon version: garcon-0.2.1
#	found garcon version: garcon-0.3.0
#	found garcon version: garcon-0.4.0
#	found garcon version: garcon-0.5.0
#	found garcon version: garcon-0.6.0
#	found garcon version: garcon-0.6.1
#	found garcon version: garcon-0.6.2
#	found garcon version: garcon-0.6.3
#	found garcon version: garcon-0.6.4
#	found garcon version: garcon-0.7.0
#	found garcon version: xfce-4.14.0
#	found garcon version: xfce-4.14pre1
#	found garcon version: xfce-4.14pre2
#	found garcon version: xfce-4.14pre3
#	found exo version: exo-0.1.1
#	found exo version: exo-0.1.2
#	found exo version: exo-0.1.3
#	found exo version: exo-0.10.0
#	found exo version: exo-0.10.1
#	found exo version: exo-0.10.2
#	found exo version: exo-0.10.3
#	found exo version: exo-0.10.4
#	found exo version: exo-0.10.5
#	found exo version: exo-0.10.6
#	found exo version: exo-0.10.7
#	found exo version: exo-0.11.0
#	found exo version: exo-0.11.1
#	found exo version: exo-0.11.2
#	found exo version: exo-0.11.3
#	found exo version: exo-0.11.4
#	found exo version: exo-0.11.5
#	found exo version: exo-0.12.0
#	found exo version: exo-0.12.1
#	found exo version: exo-0.12.10
#	found exo version: exo-0.12.11
#	found exo version: exo-0.12.2
#	found exo version: exo-0.12.3
#	found exo version: exo-0.12.4
#	found exo version: exo-0.12.5
#	found exo version: exo-0.12.6
#	found exo version: exo-0.12.7
#	found exo version: exo-0.12.8
#	found exo version: exo-0.12.9
#	found exo version: exo-0.2.0
#	found exo version: exo-0.3.0
#	found exo version: exo-0.3.1.10rc1
#	found exo version: exo-0.3.1.12rc2
#	found exo version: exo-0.3.1.6beta1
#	found exo version: exo-0.3.1.8beta2
#	found exo version: exo-0.3.100
#	found exo version: exo-0.3.101
#	found exo version: exo-0.3.102
#	found exo version: exo-0.3.103
#	found exo version: exo-0.3.104
#	found exo version: exo-0.3.105
#	found exo version: exo-0.3.106
#	found exo version: exo-0.3.107
#	found exo version: exo-0.3.2
#	found exo version: exo-0.3.4
#	found exo version: exo-0.3.80
#	found exo version: exo-0.3.91
#	found exo version: exo-0.3.92
#	found exo version: exo-0.3.93
#	found exo version: exo-0.3.99.1
#	found exo version: exo-0.5.0
#	found exo version: exo-0.5.1
#	found exo version: exo-0.5.2
#	found exo version: exo-0.5.3
#	found exo version: exo-0.5.4
#	found exo version: exo-0.5.5
#	found exo version: exo-0.5.6
#	found exo version: exo-0.6.0
#	found exo version: exo-0.6.1
#	found exo version: exo-0.6.2
#	found exo version: exo-0.7.0
#	found exo version: exo-0.7.1
#	found exo version: exo-0.7.2
#	found exo version: exo-0.7.3
#	found exo version: exo-0.8.0
#	found exo version: exo-0.9.0
#	found exo version: exo-0.9.1
#	found exo version: xfce-4.14.0
#	found exo version: xfce-4.14pre1
#	found exo version: xfce-4.14pre2
#	found exo version: xfce-4.14pre3
#	found exo version: xfce-4.4.0
#	found exo version: xfce-4.4.1
#	found exo version: xfce-4.4.2
#	found exo version: xfce-4.4.3
#	found exo version: xfce-4.4beta1
#	found exo version: xfce-4.4beta2
#	found exo version: xfce-4.4rc1
#	found exo version: xfce-4.4rc2
#	found exo version: xfce-4.6.0
#	found exo version: xfce-4.6.1
#	found exo version: xfce-4.6.4
#	found exo version: xfce-4.6alpha
#	found exo version: xfce-4.6beta1
#	found exo version: xfce-4.6beta2
#	found exo version: xfce-4.6beta3
#	found exo version: xfce-4.6rc1
#   skip development version: garcon-0.7.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/exo/default.nix 
   git commit -m 'xfce.exo: 0.12.8 -> 0.12.11'

# gigolo-0.5.0
# Listing tags for gigolo at git://git.xfce.org/apps/gigolo
#	found gigolo version: gigolo-0.2.0
#	found gigolo version: gigolo-0.2.1
#	found gigolo version: gigolo-0.3.0
#	found gigolo version: gigolo-0.3.1
#	found gigolo version: gigolo-0.3.2
#	found gigolo version: gigolo-0.4.0
#	found gigolo version: gigolo-0.4.1
#	found gigolo version: gigolo-0.4.2
#	found gigolo version: gigolo-0.4.90
#	found gigolo version: gigolo-0.4.91
#	found gigolo version: gigolo-0.5.0
#	found gigolo version: gigolo-0.5.1
#	found gigolo version: sion-0.1.0
#   use potential development version: gigolo-0.5.1
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/gigolo/default.nix 
   git commit -m 'xfce.gigolo: 0.5.0 -> 0.5.1'
# libxfce4ui-4.14.1
# Listing tags for libxfce4ui at git://git.xfce.org/xfce/libxfce4ui

# libxfce4util-4.14.0
# Listing tags for libxfce4util at git://git.xfce.org/xfce/libxfce4util
#	found libxfce4ui version: libxfce4ui-4.10.0
#	found libxfce4ui version: libxfce4ui-4.11.0
#	found libxfce4ui version: libxfce4ui-4.11.1
#	found libxfce4ui version: libxfce4ui-4.11.2
#	found libxfce4ui version: libxfce4ui-4.12.0
#	found libxfce4ui version: libxfce4ui-4.12.1
#	found libxfce4ui version: libxfce4ui-4.13.0
#	found libxfce4ui version: libxfce4ui-4.13.1
#	found libxfce4ui version: libxfce4ui-4.13.2
#	found libxfce4ui version: libxfce4ui-4.13.3
#	found libxfce4ui version: libxfce4ui-4.13.4
#	found libxfce4ui version: libxfce4ui-4.13.5
#	found libxfce4ui version: libxfce4ui-4.13.6
#	found libxfce4ui version: libxfce4ui-4.13.7
#	found libxfce4ui version: libxfce4ui-4.14.0
#	found libxfce4ui version: libxfce4ui-4.14.1
#	found libxfce4ui version: libxfce4ui-4.15.0
#	found libxfce4ui version: libxfce4ui-4.15.1
#	found libxfce4ui version: libxfce4ui-4.15.2
#	found libxfce4ui version: libxfce4ui-4.7.0
#	found libxfce4ui version: libxfce4ui-4.7.1
#	found libxfce4ui version: libxfce4ui-4.7.2
#	found libxfce4ui version: libxfce4ui-4.7.3
#	found libxfce4ui version: libxfce4ui-4.7.4
#	found libxfce4ui version: libxfce4ui-4.7.5
#	found libxfce4ui version: libxfce4ui-4.7.6
#	found libxfce4ui version: libxfce4ui-4.8.0
#	found libxfce4ui version: libxfce4ui-4.8.1
#	found libxfce4ui version: libxfce4ui-4.9.0
#	found libxfce4ui version: libxfce4ui-4.9.1
#	found libxfce4ui version: libxfce4ui-4.9.2
#	found libxfce4ui version: xfce-4.14.0
#	found libxfce4ui version: xfce-4.14pre1
#	found libxfce4ui version: xfce-4.14pre2
#	found libxfce4ui version: xfce-4.14pre3
#   skip development version: libxfce4ui-4.15.2
#   skip development version: libxfce4ui-4.15.1
#   skip development version: libxfce4ui-4.15.0

# mousepad-0.4.2
# Listing tags for mousepad at git://git.xfce.org/apps/mousepad

# orage-4.12.1
# Listing tags for orage at git://git.xfce.org/archive/orage
#	found libxfce4util version: beta1
#	found libxfce4util version: libxfce4util-4.1.3
#	found libxfce4util version: libxfce4util-4.1.4
#	found libxfce4util version: libxfce4util-4.10.0
#	found libxfce4util version: libxfce4util-4.10.1
#	found libxfce4util version: libxfce4util-4.11.0
#	found libxfce4util version: libxfce4util-4.12.0
#	found libxfce4util version: libxfce4util-4.12.1
#	found libxfce4util version: libxfce4util-4.13.0
#	found libxfce4util version: libxfce4util-4.13.1
#	found libxfce4util version: libxfce4util-4.13.2
#	found libxfce4util version: libxfce4util-4.13.3
#	found libxfce4util version: libxfce4util-4.13.4
#	found libxfce4util version: libxfce4util-4.13.5
#	found libxfce4util version: libxfce4util-4.14.0
#	found libxfce4util version: libxfce4util-4.15.0
#	found libxfce4util version: libxfce4util-4.7.0
#	found libxfce4util version: libxfce4util-4.7.1
#	found libxfce4util version: libxfce4util-4.7.2
#	found libxfce4util version: libxfce4util-4.7.3
#	found libxfce4util version: libxfce4util-4.7.4
#	found libxfce4util version: libxfce4util-4.7.5
#	found libxfce4util version: libxfce4util-4.8.0
#	found libxfce4util version: libxfce4util-4.8.1
#	found libxfce4util version: libxfce4util-4.8.2
#	found libxfce4util version: libxfce4util-4.9.0
#	found libxfce4util version: libxfce4util-4.9.1
#	found libxfce4util version: xfce-4.0.0
#	found libxfce4util version: xfce-4.0.1
#	found libxfce4util version: xfce-4.0.2
#	found libxfce4util version: xfce-4.0.3
#	found libxfce4util version: xfce-4.0.4
#	found libxfce4util version: xfce-4.0.5
#	found libxfce4util version: xfce-4.0.6
#	found libxfce4util version: xfce-4.0beta2
#	found libxfce4util version: xfce-4.0rc1
#	found libxfce4util version: xfce-4.0rc2
#	found libxfce4util version: xfce-4.0rc3
#	found libxfce4util version: xfce-4.0rc4
#	found libxfce4util version: xfce-4.14.0
#	found libxfce4util version: xfce-4.14pre1
#	found libxfce4util version: xfce-4.14pre2
#	found libxfce4util version: xfce-4.14pre3
#	found libxfce4util version: xfce-4.2.0
#	found libxfce4util version: xfce-4.2.1
#	found libxfce4util version: xfce-4.2.1.1
#	found libxfce4util version: xfce-4.2.2
#	found libxfce4util version: xfce-4.2.3
#	found libxfce4util version: xfce-4.2.3.1
#	found libxfce4util version: xfce-4.2.3.2
#	found libxfce4util version: xfce-4.2.4
#	found libxfce4util version: xfce-4.2beta1
#	found libxfce4util version: xfce-4.2beta2
#	found libxfce4util version: xfce-4.2rc1
#	found libxfce4util version: xfce-4.2rc2
#	found libxfce4util version: xfce-4.2rc3
#	found libxfce4util version: xfce-4.4.0
#	found libxfce4util version: xfce-4.4.1
#	found libxfce4util version: xfce-4.4.2
#	found libxfce4util version: xfce-4.4.3
#	found libxfce4util version: xfce-4.4beta1
#	found libxfce4util version: xfce-4.4beta2
#	found libxfce4util version: xfce-4.4rc1
#	found libxfce4util version: xfce-4.4rc2
#	found libxfce4util version: xfce-4.6.0
#	found libxfce4util version: xfce-4.6.1
#	found libxfce4util version: xfce-4.6.2
#	found libxfce4util version: xfce-4.6alpha
#	found libxfce4util version: xfce-4.6beta1
#	found libxfce4util version: xfce-4.6beta2
#	found libxfce4util version: xfce-4.6beta3
#	found libxfce4util version: xfce-4.6rc1
#	found libxfce4util version: xfce-4.6rc2
#   skip development version: libxfce4util-4.15.0
#	found mousepad version: legacy
#	found mousepad version: mousepad-0.2.10
#	found mousepad version: mousepad-0.2.12
#	found mousepad version: mousepad-0.2.16
#	found mousepad version: mousepad-0.2.2
#	found mousepad version: mousepad-0.2.4
#	found mousepad version: mousepad-0.2.6
#	found mousepad version: mousepad-0.2.8
#	found mousepad version: mousepad-0.3.0
#	found mousepad version: mousepad-0.4.0
#	found mousepad version: mousepad-0.4.1
#	found mousepad version: mousepad-0.4.2
#	found mousepad version: xfce-4.4.0
#	found mousepad version: xfce-4.4.1
#	found mousepad version: xfce-4.4.2
#	found mousepad version: xfce-4.4.3
#	found mousepad version: xfce-4.4beta1
#	found mousepad version: xfce-4.4beta2
#	found mousepad version: xfce-4.4rc1
#	found mousepad version: xfce-4.4rc2
#	found mousepad version: xfce-4.6.0

# parole-1.0.4
# Listing tags for parole at git://git.xfce.org/apps/parole
#	found orage version: BMEURER_20030703
#	found orage version: KORBINUS_20050304
#	found orage version: orage-4.10.0
#	found orage version: orage-4.12.0
#	found orage version: orage-4.12.1
#	found orage version: orage-4.5.12
#	found orage version: orage-4.5.14
#	found orage version: orage-4.7.5
#	found orage version: orage-4.8.0
#	found orage version: orage-4.8.1
#	found orage version: orage-4.8.2
#	found orage version: orage-4.8.3
#	found orage version: orage-4.8.4
#	found orage version: xfce-4.0.0
#	found orage version: xfce-4.0.2
#	found orage version: xfce-4.0.3
#	found orage version: xfce-4.0.4
#	found orage version: xfce-4.0.5
#	found orage version: xfce-4.0.6
#	found orage version: xfce-4.0rc4
#	found orage version: xfce-4.2.0
#	found orage version: xfce-4.2.1
#	found orage version: xfce-4.2.1.1
#	found orage version: xfce-4.2.2
#	found orage version: xfce-4.2.3
#	found orage version: xfce-4.2.4
#	found orage version: xfce-4.2beta1
#	found orage version: xfce-4.2beta2
#	found orage version: xfce-4.2rc1
#	found orage version: xfce-4.2rc2
#	found orage version: xfce-4.2rc3
#	found orage version: xfce-4.4.0
#	found orage version: xfce-4.4.1
#	found orage version: xfce-4.4.2
#	found orage version: xfce-4.4.3
#	found orage version: xfce-4.4beta1
#	found orage version: xfce-4.4beta2
#	found orage version: xfce-4.4rc1
#	found orage version: xfce-4.4rc2
#	found orage version: xfce-4.6.0
#	found orage version: xfce-4.6.1
#	found orage version: xfce-4.6beta1
#	found orage version: xfce-4.6beta2
#	found orage version: xfce-4.6beta3
#	found orage version: xfce-4.6rc1

# ristretto-0.10.0
# Listing tags for ristretto at git://git.xfce.org/apps/ristretto

# xfce4-terminal-0.8.8
# Listing tags for xfce4-terminal at git://git.xfce.org/apps/xfce4-terminal
#	found parole version: 0.1.90
#	found parole version: 0.1.91
#	found parole version: 0.1.95
#	found parole version: 0.1.96
#	found parole version: 0.1.98
#	found parole version: 0.1.99
#	found parole version: 0.2.0
#	found parole version: 0.2.0.1
#	found parole version: 0.2.0.2
#	found parole version: 0.2.0.5
#	found parole version: 0.2.0.6
#	found parole version: 0.3.0
#	found parole version: 0.3.0.1
#	found parole version: 0.3.0.2
#	found parole version: 0.3.0.3
#	found parole version: 0.4.0
#	found parole version: 0.5.0
#	found parole version: 0.5.1
#	found parole version: 0.5.2
#	found parole version: 0.5.3
#	found parole version: 0.5.4
#	found parole version: 0.5.90
#	found parole version: 0.5.91
#	found parole version: 0.6.0
#	found parole version: 0.6.1
#	found parole version: 0.7.0
#	found parole version: 1.90
#	found parole version: 1.91
#	found parole version: 1.96
#	found parole version: parole-0.8.0
#	found parole version: parole-0.8.1
#	found parole version: parole-0.9.0
#	found parole version: parole-0.9.1
#	found parole version: parole-0.9.2
#	found parole version: parole-1.0.0
#	found parole version: parole-1.0.1
#	found parole version: parole-1.0.2
#	found parole version: parole-1.0.3
#	found parole version: parole-1.0.4
#	found parole version: parole-1.0.5
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/parole/default.nix 
   git commit -m 'xfce.parole: 1.0.4 -> 1.0.5'
#	found ristretto version: ristretto-0.0.1
#	found ristretto version: ristretto-0.0.10
#	found ristretto version: ristretto-0.0.11
#	found ristretto version: ristretto-0.0.12
#	found ristretto version: ristretto-0.0.13
#	found ristretto version: ristretto-0.0.14
#	found ristretto version: ristretto-0.0.15
#	found ristretto version: ristretto-0.0.16
#	found ristretto version: ristretto-0.0.17
#	found ristretto version: ristretto-0.0.18
#	found ristretto version: ristretto-0.0.19
#	found ristretto version: ristretto-0.0.2
#	found ristretto version: ristretto-0.0.20
#	found ristretto version: ristretto-0.0.21
#	found ristretto version: ristretto-0.0.22
#	found ristretto version: ristretto-0.0.3
#	found ristretto version: ristretto-0.0.4
#	found ristretto version: ristretto-0.0.5
#	found ristretto version: ristretto-0.0.6
#	found ristretto version: ristretto-0.0.7
#	found ristretto version: ristretto-0.0.8
#	found ristretto version: ristretto-0.0.9
#	found ristretto version: ristretto-0.0.91
#	found ristretto version: ristretto-0.0.92
#	found ristretto version: ristretto-0.0.93
#	found ristretto version: ristretto-0.1.0
#	found ristretto version: ristretto-0.1.1
#	found ristretto version: ristretto-0.1.2
#	found ristretto version: ristretto-0.1.3
#	found ristretto version: ristretto-0.1.4
#	found ristretto version: ristretto-0.10.0
#	found ristretto version: ristretto-0.2.0
#	found ristretto version: ristretto-0.2.1
#	found ristretto version: ristretto-0.2.2
#	found ristretto version: ristretto-0.2.3
#	found ristretto version: ristretto-0.3.0
#	found ristretto version: ristretto-0.3.1
#	found ristretto version: ristretto-0.3.2
#	found ristretto version: ristretto-0.3.3
#	found ristretto version: ristretto-0.3.4
#	found ristretto version: ristretto-0.3.5
#	found ristretto version: ristretto-0.3.6
#	found ristretto version: ristretto-0.3.7
#	found ristretto version: ristretto-0.5.0
#	found ristretto version: ristretto-0.5.1
#	found ristretto version: ristretto-0.5.2
#	found ristretto version: ristretto-0.6.0
#	found ristretto version: ristretto-0.6.1
#	found ristretto version: ristretto-0.6.2
#	found ristretto version: ristretto-0.6.3
#	found ristretto version: ristretto-0.8.0
#	found ristretto version: ristretto-0.8.1
#	found ristretto version: ristretto-0.8.2
#	found ristretto version: ristretto-0.8.3
#	found ristretto version: ristretto-0.8.4
#	found ristretto version: ristretto-0.8.5
#	found xfce4-terminal version: terminal-0.1.10
#	found xfce4-terminal version: terminal-0.1.5
#	found xfce4-terminal version: terminal-0.1.6
#	found xfce4-terminal version: terminal-0.1.7
#	found xfce4-terminal version: terminal-0.1.8
#	found xfce4-terminal version: terminal-0.1.9
#	found xfce4-terminal version: terminal-0.2.0
#	found xfce4-terminal version: terminal-0.2.10
#	found xfce4-terminal version: terminal-0.2.12
#	found xfce4-terminal version: terminal-0.2.2
#	found xfce4-terminal version: terminal-0.2.4
#	found xfce4-terminal version: terminal-0.2.5.1beta1
#	found xfce4-terminal version: terminal-0.2.5.4beta2
#	found xfce4-terminal version: terminal-0.2.5.6rc1
#	found xfce4-terminal version: terminal-0.2.5.8rc2
#	found xfce4-terminal version: terminal-0.2.6
#	found xfce4-terminal version: terminal-0.2.8
#	found xfce4-terminal version: terminal-0.2.90
#	found xfce4-terminal version: terminal-0.2.99.1
#	found xfce4-terminal version: terminal-0.4.0
#	found xfce4-terminal version: terminal-0.4.1
#	found xfce4-terminal version: terminal-0.4.2
#	found xfce4-terminal version: terminal-0.4.3
#	found xfce4-terminal version: terminal-0.4.4
#	found xfce4-terminal version: terminal-0.4.5
#	found xfce4-terminal version: terminal-0.4.6
#	found xfce4-terminal version: terminal-0.4.7
#	found xfce4-terminal version: terminal-0.4.8
#	found xfce4-terminal version: xfce-4.4.0
#	found xfce4-terminal version: xfce-4.4.1
#	found xfce4-terminal version: xfce-4.4.2
#	found xfce4-terminal version: xfce-4.4.3
#	found xfce4-terminal version: xfce-4.4beta1
#	found xfce4-terminal version: xfce-4.4beta2
#	found xfce4-terminal version: xfce-4.4rc1
#	found xfce4-terminal version: xfce-4.4rc2
#	found xfce4-terminal version: xfce-4.6.0
#	found xfce4-terminal version: xfce4-terminal-0.6.0
#	found xfce4-terminal version: xfce4-terminal-0.6.1
#	found xfce4-terminal version: xfce4-terminal-0.6.2
#	found xfce4-terminal version: xfce4-terminal-0.6.3
#	found xfce4-terminal version: xfce4-terminal-0.6.90
#	found xfce4-terminal version: xfce4-terminal-0.6.91
#	found xfce4-terminal version: xfce4-terminal-0.6.92
#	found xfce4-terminal version: xfce4-terminal-0.8.0
#	found xfce4-terminal version: xfce4-terminal-0.8.1
#	found xfce4-terminal version: xfce4-terminal-0.8.2
#	found xfce4-terminal version: xfce4-terminal-0.8.3
#	found xfce4-terminal version: xfce4-terminal-0.8.4
#	found xfce4-terminal version: xfce4-terminal-0.8.5
#	found xfce4-terminal version: xfce4-terminal-0.8.5.1
#	found xfce4-terminal version: xfce4-terminal-0.8.6
#	found xfce4-terminal version: xfce4-terminal-0.8.7
#	found xfce4-terminal version: xfce4-terminal-0.8.7.1
#	found xfce4-terminal version: xfce4-terminal-0.8.7.2
#	found xfce4-terminal version: xfce4-terminal-0.8.7.3
#	found xfce4-terminal version: xfce4-terminal-0.8.7.4
#	found xfce4-terminal version: xfce4-terminal-0.8.8
#	found xfce4-terminal version: xfce4-terminal-0.8.9
#	found xfce4-terminal version: xfce4-terminal-0.8.9.1
#	found xfce4-terminal version: xfce4-terminal-0.8.9.2
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix 
   git commit -m 'xfce.xfce4-terminal: 0.8.8 -> 0.8.9.2'

# thunar-1.8.9
# Listing tags for thunar at git://git.xfce.org/xfce/thunar
#	found thunar version: thunar-0.3.0beta1
#	found thunar version: thunar-0.3.2beta2
#	found thunar version: thunar-0.4.0rc1
#	found thunar version: thunar-0.5.0rc2
#	found thunar version: thunar-0.8.0
#	found thunar version: thunar-0.9.0
#	found thunar version: thunar-0.9.80
#	found thunar version: thunar-0.9.91
#	found thunar version: thunar-0.9.92
#	found thunar version: thunar-0.9.93
#	found thunar version: thunar-0.9.99.1
#	found thunar version: thunar-1.0.0
#	found thunar version: thunar-1.0.1
#	found thunar version: thunar-1.0.2
#	found thunar version: thunar-1.1.0
#	found thunar version: thunar-1.1.1
#	found thunar version: thunar-1.1.2
#	found thunar version: thunar-1.1.3
#	found thunar version: thunar-1.1.4
#	found thunar version: thunar-1.1.5
#	found thunar version: thunar-1.1.6
#	found thunar version: thunar-1.2.0
#	found thunar version: thunar-1.2.1
#	found thunar version: thunar-1.2.2
#	found thunar version: thunar-1.2.3
#	found thunar version: thunar-1.3.0
#	found thunar version: thunar-1.3.1
#	found thunar version: thunar-1.3.2
#	found thunar version: thunar-1.4.0
#	found thunar version: thunar-1.5.0
#	found thunar version: thunar-1.5.1
#	found thunar version: thunar-1.5.2
#	found thunar version: thunar-1.5.3
#	found thunar version: thunar-1.6.0
#	found thunar version: thunar-1.6.1
#	found thunar version: thunar-1.6.10
#	found thunar version: thunar-1.6.11
#	found thunar version: thunar-1.6.12
#	found thunar version: thunar-1.6.13
#	found thunar version: thunar-1.6.14
#	found thunar version: thunar-1.6.15
#	found thunar version: thunar-1.6.16
#	found thunar version: thunar-1.6.17
#	found thunar version: thunar-1.6.18
#	found thunar version: thunar-1.6.2
#	found thunar version: thunar-1.6.3
#	found thunar version: thunar-1.6.4
#	found thunar version: thunar-1.6.5
#	found thunar version: thunar-1.6.6
#	found thunar version: thunar-1.6.7
#	found thunar version: thunar-1.6.8
#	found thunar version: thunar-1.6.9
#	found thunar version: thunar-1.7.0
#	found thunar version: thunar-1.7.1
#	found thunar version: thunar-1.7.2
#	found thunar version: thunar-1.8.0
#	found thunar version: thunar-1.8.1
#	found thunar version: thunar-1.8.10
#	found thunar version: thunar-1.8.11
#	found thunar version: thunar-1.8.12
#	found thunar version: thunar-1.8.13
#	found thunar version: thunar-1.8.14
#	found thunar version: thunar-1.8.2
#	found thunar version: thunar-1.8.3
#	found thunar version: thunar-1.8.4
#	found thunar version: thunar-1.8.5
#	found thunar version: thunar-1.8.6
#	found thunar version: thunar-1.8.7
#	found thunar version: thunar-1.8.8
#	found thunar version: thunar-1.8.9
#	found thunar version: xfce-4.14.0
#	found thunar version: xfce-4.14pre1
#	found thunar version: xfce-4.14pre2
#	found thunar version: xfce-4.14pre3
#	found thunar version: xfce-4.4.0
#	found thunar version: xfce-4.4.1
#	found thunar version: xfce-4.4.2
#	found thunar version: xfce-4.4.3
#	found thunar version: xfce-4.4beta1
#	found thunar version: xfce-4.4beta2
#	found thunar version: xfce-4.4rc1
#	found thunar version: xfce-4.4rc2
#	found thunar version: xfce-4.6.0
#	found thunar version: xfce-4.6alpha
#	found thunar version: xfce-4.6beta1
#	found thunar version: xfce-4.6beta2
#	found thunar version: xfce-4.6beta3
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/thunar/default.nix 
   git commit -m 'xfce.thunar: 1.8.9 -> 1.8.14'
# thunar-archive-plugin-0.4.0
# Listing tags for thunar-archive-plugin at git://git.xfce.org/thunar-plugins/thunar-archive-plugin
#	found thunar-archive-plugin version: thunar-archive-plugin-0.1.2
#	found thunar-archive-plugin version: thunar-archive-plugin-0.2.0
#	found thunar-archive-plugin version: thunar-archive-plugin-0.2.2
#	found thunar-archive-plugin version: thunar-archive-plugin-0.2.4
#	found thunar-archive-plugin version: thunar-archive-plugin-0.3.0
#	found thunar-archive-plugin version: thunar-archive-plugin-0.3.1
#	found thunar-archive-plugin version: thunar-archive-plugin-0.4.0

# thunar-dropbox-0.3.1
# Listing tags for thunar-dropbox at https://github.com/Jeinzi/thunar-dropbox

# thunar-volman-0.9.5
# Listing tags for thunar-volman at git://git.xfce.org/xfce/thunar-volman
#	found thunar-dropbox version: 0.2.1
#	found thunar-dropbox version: 0.3.0
#	found thunar-dropbox version: 0.3.1
#   skip development version: thunar-dropbox-0.3.1
#   skip development version: thunar-dropbox-0.3.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix 
   git commit -m 'xfce.thunar-dropbox-plugin: 0.3.1 -> 0.2.1'

# tumbler-0.2.7
# Listing tags for tumbler at git://git.xfce.org/xfce/tumbler
#	found thunar-volman version: thunar-volman-0.1.0
#	found thunar-volman version: thunar-volman-0.1.2
#	found thunar-volman version: thunar-volman-0.2.0
#	found thunar-volman version: thunar-volman-0.3.80
#	found thunar-volman version: thunar-volman-0.5.0
#	found thunar-volman version: thunar-volman-0.5.1
#	found thunar-volman version: thunar-volman-0.5.2
#	found thunar-volman version: thunar-volman-0.5.3
#	found thunar-volman version: thunar-volman-0.6.0
#	found thunar-volman version: thunar-volman-0.6.1
#	found thunar-volman version: thunar-volman-0.7.0
#	found thunar-volman version: thunar-volman-0.7.1
#	found thunar-volman version: thunar-volman-0.8.0
#	found thunar-volman version: thunar-volman-0.8.1
#	found thunar-volman version: thunar-volman-0.9.0
#	found thunar-volman version: thunar-volman-0.9.1
#	found thunar-volman version: thunar-volman-0.9.2
#	found thunar-volman version: thunar-volman-0.9.3
#	found thunar-volman version: thunar-volman-0.9.4
#	found thunar-volman version: thunar-volman-0.9.5
#	found thunar-volman version: xfce-4.14.0
#	found thunar-volman version: xfce-4.14pre1
#	found thunar-volman version: xfce-4.14pre2
#	found thunar-volman version: xfce-4.14pre3
#	found thunar-volman version: xfce-4.6alpha
#   use potential development version: thunar-volman-0.9.5

#	found tumbler version: tumbler-0.1.0
#	found tumbler version: tumbler-0.1.1
#	found tumbler version: tumbler-0.1.2
#	found tumbler version: tumbler-0.1.20
#	found tumbler version: tumbler-0.1.21
#	found tumbler version: tumbler-0.1.22
#	found tumbler version: tumbler-0.1.23
#	found tumbler version: tumbler-0.1.24
#	found tumbler version: tumbler-0.1.25
#	found tumbler version: tumbler-0.1.26
#	found tumbler version: tumbler-0.1.27
#	found tumbler version: tumbler-0.1.28
#	found tumbler version: tumbler-0.1.29
#	found tumbler version: tumbler-0.1.3
#	found tumbler version: tumbler-0.1.30
#	found tumbler version: tumbler-0.1.31
#	found tumbler version: tumbler-0.1.32
#	found tumbler version: tumbler-0.1.33
#	found tumbler version: tumbler-0.1.4
#	found tumbler version: tumbler-0.1.5
#	found tumbler version: tumbler-0.1.6
#	found tumbler version: tumbler-0.1.90
#	found tumbler version: tumbler-0.1.92
#	found tumbler version: tumbler-0.1.92.1
#	found tumbler version: tumbler-0.2.0
#	found tumbler version: tumbler-0.2.1
#	found tumbler version: tumbler-0.2.2
#	found tumbler version: tumbler-0.2.3
#	found tumbler version: tumbler-0.2.4
#	found tumbler version: tumbler-0.2.5
#	found tumbler version: tumbler-0.2.6
#	found tumbler version: tumbler-0.2.7
#	found tumbler version: tumbler-0.2.8
#	found tumbler version: xfce-4.14.0
#	found tumbler version: xfce-4.14pre1
#	found tumbler version: xfce-4.14pre2
#	found tumbler version: xfce-4.14pre3
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/tumbler/default.nix 
   git commit -m 'xfce.tumbler: 0.2.7 -> 0.2.8'

# xfburn-0.6.1
# Listing tags for xfburn at git://git.xfce.org/apps/xfburn
#	found xfburn version: xfburn-0.1.0alpha
#	found xfburn version: xfburn-0.2.0beta
#	found xfburn version: xfburn-0.3.0
#	found xfburn version: xfburn-0.3.1
#	found xfburn version: xfburn-0.3.2
#	found xfburn version: xfburn-0.4.0
#	found xfburn version: xfburn-0.4.0beta1
#	found xfburn version: xfburn-0.4.1
#	found xfburn version: xfburn-0.4.2
#	found xfburn version: xfburn-0.4.3
#	found xfburn version: xfburn-0.5.0
#	found xfburn version: xfburn-0.5.2
#	found xfburn version: xfburn-0.5.4
#	found xfburn version: xfburn-0.5.5
#	found xfburn version: xfburn-0.6.0
#	found xfburn version: xfburn-0.6.1
#	found xfburn version: xfburn-0.6.2
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfburn/default.nix 
   git commit -m 'xfce.xfburn: 0.6.1 -> 0.6.2'
# xfce4-appfinder-4.14.0
# Listing tags for xfce4-appfinder at git://git.xfce.org/xfce/xfce4-appfinder

# xfce4-battery-plugin-1.1.2
# Listing tags for xfce4-battery-plugin at git://git.xfce.org/panel-plugins/xfce4-battery-plugin
#	found xfce4-appfinder version: D20040507
#	found xfce4-appfinder version: xfce-4.14.0
#	found xfce4-appfinder version: xfce-4.14pre1
#	found xfce4-appfinder version: xfce-4.14pre2
#	found xfce4-appfinder version: xfce-4.14pre3
#	found xfce4-appfinder version: xfce-4.2.0
#	found xfce4-appfinder version: xfce-4.2.1
#	found xfce4-appfinder version: xfce-4.2.1.1
#	found xfce4-appfinder version: xfce-4.2.2
#	found xfce4-appfinder version: xfce-4.2.3
#	found xfce4-appfinder version: xfce-4.2.4
#	found xfce4-appfinder version: xfce-4.2beta1
#	found xfce4-appfinder version: xfce-4.2beta2
#	found xfce4-appfinder version: xfce-4.2rc1
#	found xfce4-appfinder version: xfce-4.2rc2
#	found xfce4-appfinder version: xfce-4.2rc3
#	found xfce4-appfinder version: xfce-4.4.0
#	found xfce4-appfinder version: xfce-4.4.1
#	found xfce4-appfinder version: xfce-4.4.2
#	found xfce4-appfinder version: xfce-4.4.3
#	found xfce4-appfinder version: xfce-4.4beta1
#	found xfce4-appfinder version: xfce-4.4beta2
#	found xfce4-appfinder version: xfce-4.4rc1
#	found xfce4-appfinder version: xfce-4.4rc2
#	found xfce4-appfinder version: xfce-4.6.0
#	found xfce4-appfinder version: xfce-4.6.1
#	found xfce4-appfinder version: xfce-4.6.2
#	found xfce4-appfinder version: xfce-4.6alpha
#	found xfce4-appfinder version: xfce-4.6beta1
#	found xfce4-appfinder version: xfce-4.6beta2
#	found xfce4-appfinder version: xfce-4.6beta3
#	found xfce4-appfinder version: xfce-4.6rc1
#	found xfce4-appfinder version: xfce4-appfinder-4.10.0
#	found xfce4-appfinder version: xfce4-appfinder-4.10.1
#	found xfce4-appfinder version: xfce4-appfinder-4.11.0
#	found xfce4-appfinder version: xfce4-appfinder-4.12.0
#	found xfce4-appfinder version: xfce4-appfinder-4.13.0
#	found xfce4-appfinder version: xfce4-appfinder-4.13.1
#	found xfce4-appfinder version: xfce4-appfinder-4.13.2
#	found xfce4-appfinder version: xfce4-appfinder-4.13.3
#	found xfce4-appfinder version: xfce4-appfinder-4.13.4
#	found xfce4-appfinder version: xfce4-appfinder-4.13.5
#	found xfce4-appfinder version: xfce4-appfinder-4.14.0
#	found xfce4-appfinder version: xfce4-appfinder-4.7.0
#	found xfce4-appfinder version: xfce4-appfinder-4.7.1
#	found xfce4-appfinder version: xfce4-appfinder-4.7.2
#	found xfce4-appfinder version: xfce4-appfinder-4.8.0
#	found xfce4-appfinder version: xfce4-appfinder-4.9.0
#	found xfce4-appfinder version: xfce4-appfinder-4.9.1
#	found xfce4-appfinder version: xfce4-appfinder-4.9.2
#	found xfce4-appfinder version: xfce4-appfinder-4.9.3
#	found xfce4-appfinder version: xfce4-appfinder-4.9.4
#	found xfce4-appfinder version: xfce4-appfinder-4.9.5

# xfce4-clipman-plugin-1.4.3
# Listing tags for xfce4-clipman-plugin at git://git.xfce.org/panel-plugins/xfce4-clipman-plugin
#	found xfce4-battery-plugin version: 0.4.90.2
#	found xfce4-battery-plugin version: 0.5.0
#	found xfce4-battery-plugin version: 0.5.1
#	found xfce4-battery-plugin version: 0.5.90.2
#	found xfce4-battery-plugin version: 1.0.0
#	found xfce4-battery-plugin version: 1.0.1
#	found xfce4-battery-plugin version: 1.0.2
#	found xfce4-battery-plugin version: 1.0.3
#	found xfce4-battery-plugin version: 1.0.4
#	found xfce4-battery-plugin version: 1.0.5
#	found xfce4-battery-plugin version: 1.0.99
#	found xfce4-battery-plugin version: 1.1.0
#	found xfce4-battery-plugin version: 1.1.1
#	found xfce4-battery-plugin version: 1.1.2
#	found xfce4-battery-plugin version: 1.1.3
#	found xfce4-battery-plugin version: BMEURER_20030717
#   use potential development version: xfce4-battery-plugin-1.1.3
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-battery-plugin/default.nix 
   git commit -m 'xfce.xfce4-battery-plugin: 1.1.2 -> 1.1.3'
#	found xfce4-clipman-plugin version: 0.5.99.1
#	found xfce4-clipman-plugin version: 0.8.0
#	found xfce4-clipman-plugin version: 0.8.1
#	found xfce4-clipman-plugin version: 0.9.0
#	found xfce4-clipman-plugin version: 0.9.1
#	found xfce4-clipman-plugin version: 1.0.0
#	found xfce4-clipman-plugin version: 1.0.1
#	found xfce4-clipman-plugin version: 1.0.2
#	found xfce4-clipman-plugin version: 1.1.0
#	found xfce4-clipman-plugin version: 1.1.1
#	found xfce4-clipman-plugin version: 1.1.2
#	found xfce4-clipman-plugin version: 1.1.3
#	found xfce4-clipman-plugin version: 1.2.0
#	found xfce4-clipman-plugin version: 1.2.1
#	found xfce4-clipman-plugin version: 1.2.2
#	found xfce4-clipman-plugin version: 1.2.3
#	found xfce4-clipman-plugin version: 1.2.4
#	found xfce4-clipman-plugin version: 1.2.5
#	found xfce4-clipman-plugin version: 1.2.6
#	found xfce4-clipman-plugin version: 1.4.0
#	found xfce4-clipman-plugin version: 1.4.1
#	found xfce4-clipman-plugin version: 1.4.2
#	found xfce4-clipman-plugin version: 1.4.3
#	found xfce4-clipman-plugin version: D20031008
#	found xfce4-clipman-plugin version: xfce4-clipman-plugin-1.4.4
#	found xfce4-clipman-plugin version: xfce4-clipman-plugin-1.6.0
#	found xfce4-clipman-plugin version: xfce4-clipman-plugin-1.6.1

# xfce4-cpufreq-plugin-1.2.1
# Listing tags for xfce4-cpufreq-plugin at git://git.xfce.org/panel-plugins/xfce4-cpufreq-plugin
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix 
   git commit -m 'xfce.xfce4-clipman-plugin: 1.4.3 -> 1.6.1'
#	found xfce4-cpufreq-plugin version: release-0.0.1
#	found xfce4-cpufreq-plugin version: release-1.0.0
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.1.0
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.1.1
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.1.2
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.1.3
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.1.90
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.2.0
#	found xfce4-cpufreq-plugin version: xfce4-cpufreq-plugin-1.2.1

# xfce4-cpugraph-plugin-1.0.5
# Listing versions for xfce4-cpugraph-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-cpugraph-plugin

# xfce4-datetime-plugin-0.8.0
# Listing tags for xfce4-datetime-plugin at git://git.xfce.org/panel-plugins/xfce4-datetime-plugin
#	found xfce4-datetime-plugin version: datetime-0.3.0
#	found xfce4-datetime-plugin version: datetime-0.3.1
#	found xfce4-datetime-plugin version: datetime-0.3.2
#	found xfce4-datetime-plugin version: datetime-0.4.0
#	found xfce4-datetime-plugin version: datetime-0.4.1
#	found xfce4-datetime-plugin version: datetime-0.4.2
#	found xfce4-datetime-plugin version: datetime-0.4.3
#	found xfce4-datetime-plugin version: datetime-0.5.0
#	found xfce4-datetime-plugin version: datetime-0.6.0
#	found xfce4-datetime-plugin version: datetime-0.6.1
#	found xfce4-datetime-plugin version: datetime-0.6.2
#	found xfce4-datetime-plugin version: datetime-0.7.0
#	found xfce4-datetime-plugin version: datetime-0.7.1
#	found xfce4-datetime-plugin version: datetime-0.8.0

# xfce4-dev-tools-4.14.0
# Listing tags for xfce4-dev-tools at git://git.xfce.org/xfce/xfce4-dev-tools

# xfce4-dict-0.8.2
#	found xfce4-dev-tools version: BMEURER_20050126
#	found xfce4-dev-tools version: release-4.3.0
#	found xfce4-dev-tools version: xfce-4.14.0
#	found xfce4-dev-tools version: xfce-4.14pre2
#	found xfce4-dev-tools version: xfce-4.14pre3
#	found xfce4-dev-tools version: xfce-4.4.0
#	found xfce4-dev-tools version: xfce-4.4.1
#	found xfce4-dev-tools version: xfce-4.4.2
#	found xfce4-dev-tools version: xfce-4.4beta1
#	found xfce4-dev-tools version: xfce-4.4beta2
#	found xfce4-dev-tools version: xfce-4.4rc1
#	found xfce4-dev-tools version: xfce-4.4rc2
#	found xfce4-dev-tools version: xfce-4.6.0
#	found xfce4-dev-tools version: xfce-4.6alpha
#	found xfce4-dev-tools version: xfce-4.6beta1
#	found xfce4-dev-tools version: xfce-4.6beta2
#	found xfce4-dev-tools version: xfce-4.6beta3
#	found xfce4-dev-tools version: xfce-4.6rc1
#	found xfce4-dev-tools version: xfce4-dev-tools-4.10.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.11.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.11.1
#	found xfce4-dev-tools version: xfce4-dev-tools-4.12.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.13.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.14.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.7.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.7.1
#	found xfce4-dev-tools version: xfce4-dev-tools-4.7.2
#	found xfce4-dev-tools version: xfce4-dev-tools-4.7.3
#	found xfce4-dev-tools version: xfce4-dev-tools-4.7.4
#	found xfce4-dev-tools version: xfce4-dev-tools-4.8.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.9.0
#	found xfce4-dev-tools version: xfce4-dev-tools-4.9.1
#	found xfce4-dev-tools version: xfce4-dev-tools-4.9.2
# Listing tags for xfce4-dict at git://git.xfce.org/apps/xfce4-dict

# xfce4-dict-plugin-0.3.0
# Listing versions for xfce4-dict-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-dict-plugin

# xfce4-embed-plugin-1.6.0
# Listing versions for xfce4-embed-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-embed-plugin
#	found xfce4-dict version: xfce4-dict-0.4.0
#	found xfce4-dict version: xfce4-dict-0.4.1
#	found xfce4-dict version: xfce4-dict-0.5.0
#	found xfce4-dict version: xfce4-dict-0.5.1
#	found xfce4-dict version: xfce4-dict-0.5.2
#	found xfce4-dict version: xfce4-dict-0.5.3
#	found xfce4-dict version: xfce4-dict-0.6.0
#	found xfce4-dict version: xfce4-dict-0.7.0
#	found xfce4-dict version: xfce4-dict-0.7.1
#	found xfce4-dict version: xfce4-dict-0.7.2
#	found xfce4-dict version: xfce4-dict-0.7.99
#	found xfce4-dict version: xfce4-dict-0.8.0
#	found xfce4-dict version: xfce4-dict-0.8.1
#	found xfce4-dict version: xfce4-dict-0.8.2
#	found xfce4-dict version: xfce4-dict-0.8.3
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfce4-dict/default.nix 
   git commit -m 'xfce.xfce4-dict: 0.8.2 -> 0.8.3'
#	found xfce4-cpugraph-plugin version: 0.3.0
#	found xfce4-cpugraph-plugin version: 0.4.0
#	found xfce4-cpugraph-plugin version: 1.0.0
#	found xfce4-cpugraph-plugin version: 1.0.1
#	found xfce4-cpugraph-plugin version: 1.0.2
#	found xfce4-cpugraph-plugin version: 1.0.3
#	found xfce4-cpugraph-plugin version: 1.0.4
#	found xfce4-cpugraph-plugin version: 1.0.5
#	found xfce4-cpugraph-plugin version: 1.0.90
#	found xfce4-cpugraph-plugin version: 1.0.91
#	found xfce4-cpugraph-plugin version: 1.1.0
#   skip development version: xfce4-cpugraph-plugin-1.1.0
#   skip development version: xfce4-cpugraph-plugin-1.0.91
#   skip development version: xfce4-cpugraph-plugin-1.0.90

# xfce4-eyes-plugin-4.4.4
# Listing versions for xfce4-eyes-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-eyes-plugin
#	found xfce4-dict-plugin version: 0.1.0
#	found xfce4-dict-plugin version: 0.2.1
#	found xfce4-dict-plugin version: 0.3.0
#   skip development version: xfce4-dict-plugin-0.3.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-dict-plugin.nix 
   git commit -m 'xfce.xfce4-dict-plugin: 0.3.0 -> 0.2.1'

# xfce4-fsguard-plugin-1.0.2
# Listing versions for xfce4-fsguard-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-fsguard-plugin
#	found xfce4-eyes-plugin version: 4.3.99.1
#	found xfce4-eyes-plugin version: 4.4.0
#	found xfce4-eyes-plugin version: 4.4.1
#	found xfce4-eyes-plugin version: 4.4.2
#	found xfce4-eyes-plugin version: 4.4.3
#	found xfce4-eyes-plugin version: 4.4.4
#	found xfce4-eyes-plugin version: 4.4.5
#	found xfce4-eyes-plugin version: 4.4.99
#	found xfce4-eyes-plugin version: 4.5.0
#	found xfce4-embed-plugin version: 0.8.0
#	found xfce4-embed-plugin version: 1.0.0
#	found xfce4-embed-plugin version: 1.2.0
#	found xfce4-embed-plugin version: 1.4.0
#	found xfce4-embed-plugin version: 1.4.1
#	found xfce4-embed-plugin version: 1.6.0
#   skip development version: xfce4-eyes-plugin-4.5.0
#   skip development version: xfce4-eyes-plugin-4.4.99
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-eyes-plugin.nix 
   git commit -m 'xfce.xfce4-eyes-plugin: 4.4.4 -> 4.4.5'

# xfce4-genmon-plugin-3.4.0
# Listing versions for xfce4-genmon-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-genmon-plugin
#	found xfce4-fsguard-plugin version: 0.3.0
#	found xfce4-fsguard-plugin version: 0.3.99.1
#	found xfce4-fsguard-plugin version: 0.3.99.2
#	found xfce4-fsguard-plugin version: 0.4.0
#	found xfce4-fsguard-plugin version: 0.4.1
#	found xfce4-fsguard-plugin version: 0.4.2
#	found xfce4-fsguard-plugin version: 1.0.0
#	found xfce4-fsguard-plugin version: 1.0.1
#	found xfce4-fsguard-plugin version: 1.0.2
#	found xfce4-fsguard-plugin version: 1.0.99
#	found xfce4-fsguard-plugin version: 1.1.0
#	found xfce4-fsguard-plugin version: 1.1.1
#   skip development version: xfce4-fsguard-plugin-1.1.1
#   skip development version: xfce4-fsguard-plugin-1.1.0
#   skip development version: xfce4-fsguard-plugin-1.0.99

# xfce4-icon-theme-4.4.3
# Listing versions for xfce4-icon-theme at https://archive.xfce.org/src/art/xfce4-icon-theme

# xfce4-mailwatch-plugin-1.2.0
# Listing versions for xfce4-mailwatch-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-mailwatch-plugin

# xfce4-mpc-plugin-0.4.5
# Listing versions for xfce4-mpc-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-mpc-plugin
#	found xfce4-mailwatch-plugin version: 1.2.0

# xfce4-netload-plugin-1.3.1
# Listing tags for xfce4-netload-plugin at git://git.xfce.org/panel-plugins/xfce4-netload-plugin
#	found xfce4-netload-plugin version: start
#	found xfce4-netload-plugin version: version-0.2.0
#	found xfce4-netload-plugin version: version-0.2.0pre1
#	found xfce4-netload-plugin version: version-0.2.0pre2
#	found xfce4-netload-plugin version: version-0.2.0pre3
#	found xfce4-netload-plugin version: version-0.2.0pre4
#	found xfce4-netload-plugin version: version-0.2.0pre5
#	found xfce4-netload-plugin version: version-0.2.0pre6
#	found xfce4-netload-plugin version: version-0.2.1
#	found xfce4-netload-plugin version: version-0.2.2
#	found xfce4-netload-plugin version: version-0.2.3
#	found xfce4-netload-plugin version: version-0.2.4
#	found xfce4-netload-plugin version: version-0.3.0
#	found xfce4-netload-plugin version: version-0.3.1
#	found xfce4-netload-plugin version: version-0.3.2
#	found xfce4-netload-plugin version: version-0.3.3
#	found xfce4-netload-plugin version: version-0.4.0
#	found xfce4-netload-plugin version: version-1.0.0
#	found xfce4-netload-plugin version: version-1.1.0
#	found xfce4-netload-plugin version: version-1.2.0
#	found xfce4-netload-plugin version: version-1.2.1
#	found xfce4-netload-plugin version: version-1.2.2
#	found xfce4-netload-plugin version: version-1.2.3
#	found xfce4-netload-plugin version: version-1.2.99
#	found xfce4-netload-plugin version: version-1.3.0
#	found xfce4-netload-plugin version: version-1.3.1
#	found xfce4-netload-plugin version: version-1.3.2
#   skip development version: xfce4-netload-plugin-1.3.2
#   skip development version: xfce4-netload-plugin-1.3.1
#   skip development version: xfce4-netload-plugin-1.3.0
#   skip development version: xfce4-netload-plugin-1.2.99
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix 
   git commit -m 'xfce.xfce4-netload-plugin: 1.3.1 -> 1.2.3'
#	found xfce4-genmon-plugin version: 2.0
#	found xfce4-genmon-plugin version: 3.1
#	found xfce4-genmon-plugin version: 3.2
#	found xfce4-genmon-plugin version: 3.3.0
#	found xfce4-genmon-plugin version: 3.3.1
#	found xfce4-genmon-plugin version: 3.4.0
#	found xfce4-genmon-plugin version: 3.99.0
#	found xfce4-genmon-plugin version: 4.0.0
#	found xfce4-genmon-plugin version: 4.0.1
#	found xfce4-genmon-plugin version: 4.0.2
#	found xfce4-icon-theme version: 4.1.90
#	found xfce4-icon-theme version: 4.1.91
#	found xfce4-icon-theme version: 4.1.99.1
#	found xfce4-icon-theme version: 4.1.99.2
#	found xfce4-icon-theme version: 4.1.99.3
#	found xfce4-icon-theme version: 4.2.0
#	found xfce4-icon-theme version: 4.2.0
#	found xfce4-icon-theme version: 4.2.1
#	found xfce4-icon-theme version: 4.2.2
#	found xfce4-icon-theme version: 4.2.3
#	found xfce4-icon-theme version: 4.2.4
#	found xfce4-icon-theme version: 4.3.90.1
#	found xfce4-icon-theme version: 4.3.90.2
#	found xfce4-icon-theme version: 4.3.99.1
#	found xfce4-icon-theme version: 4.3.99.2
#	found xfce4-icon-theme version: 4.4.0
#	found xfce4-icon-theme version: 4.4.1
#	found xfce4-icon-theme version: 4.4.2
#	found xfce4-icon-theme version: 4.4.2
#	found xfce4-icon-theme version: 4.4.3
#	found xfce4-icon-theme version: 4.4.3
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-genmon-plugin.nix 
   git commit -m 'xfce.xfce4-genmon-plugin: 3.4.0 -> 4.0.2'

# xfce4-notes-plugin-1.7.7
# Listing versions for xfce4-notes-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-notes-plugin
#	found xfce4-mpc-plugin version: 0.1.0
#	found xfce4-mpc-plugin version: 0.2.0
#	found xfce4-mpc-plugin version: 0.3.0
#	found xfce4-mpc-plugin version: 0.3.1
#	found xfce4-mpc-plugin version: 0.3.2
#	found xfce4-mpc-plugin version: 0.3.3
#	found xfce4-mpc-plugin version: 0.3.4
#	found xfce4-mpc-plugin version: 0.3.5
#	found xfce4-mpc-plugin version: 0.3.6
#	found xfce4-mpc-plugin version: 0.4.0
#	found xfce4-mpc-plugin version: 0.4.1
#	found xfce4-mpc-plugin version: 0.4.2
#	found xfce4-mpc-plugin version: 0.4.3
#	found xfce4-mpc-plugin version: 0.4.4
#	found xfce4-mpc-plugin version: 0.4.5
#	found xfce4-mpc-plugin version: 0.4.99
#	found xfce4-mpc-plugin version: 0.5.0
#	found xfce4-mpc-plugin version: 0.5.1
#	found xfce4-mpc-plugin version: 0.5.2
#   skip development version: xfce4-mpc-plugin-0.5.2
#   skip development version: xfce4-mpc-plugin-0.5.1
#   skip development version: xfce4-mpc-plugin-0.5.0
#   skip development version: xfce4-mpc-plugin-0.4.99

# xfce4-notifyd-0.4.4
# Listing tags for xfce4-notifyd at git://git.xfce.org/apps/xfce4-notifyd

# xfce4-panel-4.14.0
# Listing tags for xfce4-panel at git://git.xfce.org/xfce/xfce4-panel
#	found xfce4-notifyd version: xfce4-notifyd-0.1.0
#	found xfce4-notifyd version: xfce4-notifyd-0.1.1
#	found xfce4-notifyd version: xfce4-notifyd-0.2.0
#	found xfce4-notifyd version: xfce4-notifyd-0.2.1
#	found xfce4-notifyd version: xfce4-notifyd-0.2.2
#	found xfce4-notifyd version: xfce4-notifyd-0.2.3
#	found xfce4-notifyd version: xfce4-notifyd-0.2.4
#	found xfce4-notifyd version: xfce4-notifyd-0.3.0
#	found xfce4-notifyd version: xfce4-notifyd-0.3.1
#	found xfce4-notifyd version: xfce4-notifyd-0.3.2
#	found xfce4-notifyd version: xfce4-notifyd-0.3.3
#	found xfce4-notifyd version: xfce4-notifyd-0.3.4
#	found xfce4-notifyd version: xfce4-notifyd-0.3.5
#	found xfce4-notifyd version: xfce4-notifyd-0.3.6
#	found xfce4-notifyd version: xfce4-notifyd-0.4.0
#	found xfce4-notifyd version: xfce4-notifyd-0.4.1
#	found xfce4-notifyd version: xfce4-notifyd-0.4.2
#	found xfce4-notifyd version: xfce4-notifyd-0.4.3
#	found xfce4-notifyd version: xfce4-notifyd-0.4.4
#	found xfce4-notifyd version: xfce4-notifyd-0.6.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix 
   git commit -m 'xfce.xfce4-notifyd: 0.4.4 -> 0.6.0'
#	found xfce4-panel version: beta1
#	found xfce4-panel version: start
#	found xfce4-panel version: xfce-4.0.0
#	found xfce4-panel version: xfce-4.0.1
#	found xfce4-panel version: xfce-4.0.2
#	found xfce4-panel version: xfce-4.0.3
#	found xfce4-panel version: xfce-4.0.4
#	found xfce4-panel version: xfce-4.0.5
#	found xfce4-panel version: xfce-4.0.6
#	found xfce4-panel version: xfce-4.0beta2
#	found xfce4-panel version: xfce-4.0rc1
#	found xfce4-panel version: xfce-4.0rc2
#	found xfce4-panel version: xfce-4.0rc3
#	found xfce4-panel version: xfce-4.0rc4
#	found xfce4-panel version: xfce-4.14.0
#	found xfce4-panel version: xfce-4.14pre1
#	found xfce4-panel version: xfce-4.14pre2
#	found xfce4-panel version: xfce-4.14pre3
#	found xfce4-panel version: xfce-4.2.0
#	found xfce4-panel version: xfce-4.2.1
#	found xfce4-panel version: xfce-4.2.1.1
#	found xfce4-panel version: xfce-4.2.2
#	found xfce4-panel version: xfce-4.2.3
#	found xfce4-panel version: xfce-4.2.4
#	found xfce4-panel version: xfce-4.2beta1
#	found xfce4-panel version: xfce-4.2beta2
#	found xfce4-panel version: xfce-4.2rc1
#	found xfce4-panel version: xfce-4.2rc2
#	found xfce4-panel version: xfce-4.2rc3
#	found xfce4-panel version: xfce-4.4.0
#	found xfce4-panel version: xfce-4.4.1
#	found xfce4-panel version: xfce-4.4.2
#	found xfce4-panel version: xfce-4.4.3
#	found xfce4-panel version: xfce-4.4beta1
#	found xfce4-panel version: xfce-4.4beta2
#	found xfce4-panel version: xfce-4.4rc1
#	found xfce4-panel version: xfce-4.4rc2
#	found xfce4-panel version: xfce-4.6-master
#	found xfce4-panel version: xfce-4.6.0
#	found xfce4-panel version: xfce-4.6.1
#	found xfce4-panel version: xfce-4.6.2
#	found xfce4-panel version: xfce-4.6.3
#	found xfce4-panel version: xfce-4.6.4
#	found xfce4-panel version: xfce-4.6alpha
#	found xfce4-panel version: xfce-4.6beta1
#	found xfce4-panel version: xfce-4.6beta2
#	found xfce4-panel version: xfce-4.6beta3
#	found xfce4-panel version: xfce-4.6rc1
#	found xfce4-panel version: xfce-panel-4.14.1
#	found xfce4-panel version: xfce4-panel-4.10.0
#	found xfce4-panel version: xfce4-panel-4.10.1
#	found xfce4-panel version: xfce4-panel-4.11.0
#	found xfce4-panel version: xfce4-panel-4.11.1
#	found xfce4-panel version: xfce4-panel-4.11.2
#	found xfce4-panel version: xfce4-panel-4.12.0
#	found xfce4-panel version: xfce4-panel-4.12.1
#	found xfce4-panel version: xfce4-panel-4.12.2
#	found xfce4-panel version: xfce4-panel-4.13.0
#	found xfce4-panel version: xfce4-panel-4.13.1
#	found xfce4-panel version: xfce4-panel-4.13.2
#	found xfce4-panel version: xfce4-panel-4.13.3
#	found xfce4-panel version: xfce4-panel-4.13.4
#	found xfce4-panel version: xfce4-panel-4.13.5
#	found xfce4-panel version: xfce4-panel-4.13.6
#	found xfce4-panel version: xfce4-panel-4.13.7
#	found xfce4-panel version: xfce4-panel-4.14.0
#	found xfce4-panel version: xfce4-panel-4.14.1
#	found xfce4-panel version: xfce4-panel-4.14.2
#	found xfce4-panel version: xfce4-panel-4.14.3
#	found xfce4-panel version: xfce4-panel-4.15.0
#	found xfce4-panel version: xfce4-panel-4.15.1
#	found xfce4-panel version: xfce4-panel-4.15.2
#	found xfce4-panel version: xfce4-panel-4.7.0
#	found xfce4-panel version: xfce4-panel-4.7.1
#	found xfce4-panel version: xfce4-panel-4.7.2
#	found xfce4-panel version: xfce4-panel-4.7.3
#	found xfce4-panel version: xfce4-panel-4.7.4
#	found xfce4-panel version: xfce4-panel-4.7.5
#	found xfce4-panel version: xfce4-panel-4.7.6
#	found xfce4-panel version: xfce4-panel-4.7.7
#	found xfce4-panel version: xfce4-panel-4.8.0
#	found xfce4-panel version: xfce4-panel-4.8.1
#	found xfce4-panel version: xfce4-panel-4.8.2
#	found xfce4-panel version: xfce4-panel-4.8.3
#	found xfce4-panel version: xfce4-panel-4.8.4
#	found xfce4-panel version: xfce4-panel-4.8.5
#	found xfce4-panel version: xfce4-panel-4.8.6
#	found xfce4-panel version: xfce4-panel-4.9.0
#	found xfce4-panel version: xfce4-panel-4.9.1
#	found xfce4-panel version: xfce4-panel-4.9.2
#   skip development version: xfce4-panel-4.15.2
#   skip development version: xfce4-panel-4.15.1
#   skip development version: xfce4-panel-4.15.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/xfce4-panel/default.nix 
   git commit -m 'xfce.xfce4-panel: 4.14.0 -> 4.14.3'

# xfce4-power-manager-1.6.5
# Listing tags for xfce4-power-manager at git://git.xfce.org/xfce/xfce4-power-manager
#	found xfce4-power-manager version: 0.6.0
#	found xfce4-power-manager version: 0.6.0beta1
#	found xfce4-power-manager version: 0.6.0rc1
#	found xfce4-power-manager version: 0.6.1
#	found xfce4-power-manager version: 0.6.2
#	found xfce4-power-manager version: 0.6.4
#	found xfce4-power-manager version: 0.6.5
#	found xfce4-power-manager version: 0.8.0
#	found xfce4-power-manager version: 0.8.0alpha
#	found xfce4-power-manager version: 0.8.0alpha2
#	found xfce4-power-manager version: 0.8.0beta1
#	found xfce4-power-manager version: 0.8.0beta2
#	found xfce4-power-manager version: 0.8.0rc1
#	found xfce4-power-manager version: 0.8.0rc2
#	found xfce4-power-manager version: 0.8.1
#	found xfce4-power-manager version: 0.8.1.1
#	found xfce4-power-manager version: 0.8.2
#	found xfce4-power-manager version: 0.8.3
#	found xfce4-power-manager version: 0.8.3.1
#	found xfce4-power-manager version: 0.8.4
#	found xfce4-power-manager version: 0.8.4.1
#	found xfce4-power-manager version: 0.8.4.2
#	found xfce4-power-manager version: 0.8.5
#	found xfce4-power-manager version: 0.9.90
#	found xfce4-power-manager version: 0.9.98
#	found xfce4-power-manager version: 1.0.0
#	found xfce4-power-manager version: 1.0.1
#	found xfce4-power-manager version: 1.0.10
#	found xfce4-power-manager version: 1.0.11
#	found xfce4-power-manager version: 1.0.2
#	found xfce4-power-manager version: 1.0.3
#	found xfce4-power-manager version: xfce-4.14.0
#	found xfce4-power-manager version: xfce-4.14pre1
#	found xfce4-power-manager version: xfce-4.14pre2
#	found xfce4-power-manager version: xfce-4.14pre3
#	found xfce4-power-manager version: xfce4-power-manager-1.1.0
#	found xfce4-power-manager version: xfce4-power-manager-1.2.0
#	found xfce4-power-manager version: xfce4-power-manager-1.3.0
#	found xfce4-power-manager version: xfce4-power-manager-1.3.1
#	found xfce4-power-manager version: xfce4-power-manager-1.3.2
#	found xfce4-power-manager version: xfce4-power-manager-1.4.0
#	found xfce4-power-manager version: xfce4-power-manager-1.4.1
#	found xfce4-power-manager version: xfce4-power-manager-1.4.2
#	found xfce4-power-manager version: xfce4-power-manager-1.4.3
#	found xfce4-power-manager version: xfce4-power-manager-1.4.4
#	found xfce4-power-manager version: xfce4-power-manager-1.5.0
#	found xfce4-power-manager version: xfce4-power-manager-1.5.1
#	found xfce4-power-manager version: xfce4-power-manager-1.5.2
#	found xfce4-power-manager version: xfce4-power-manager-1.6.0
#	found xfce4-power-manager version: xfce4-power-manager-1.6.1
#	found xfce4-power-manager version: xfce4-power-manager-1.6.2
#	found xfce4-power-manager version: xfce4-power-manager-1.6.3
#	found xfce4-power-manager version: xfce4-power-manager-1.6.4
#	found xfce4-power-manager version: xfce4-power-manager-1.6.5
#	found xfce4-power-manager version: xfce4-power-manager-1.6.6
#	found xfce4-power-manager version: xfce4-power-manager-1.7.0
#   skip development version: xfce4-power-manager-1.7.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix 
   git commit -m 'xfce.xfce4-power-manager: 1.6.5 -> 1.6.6'

# xfce4-pulseaudio-plugin-0.4.2
# Listing tags for xfce4-pulseaudio-plugin at git://git.xfce.org/panel-plugins/xfce4-pulseaudio-plugin
#	found xfce4-notes-plugin version: 0.11.1
#	found xfce4-notes-plugin version: 1.3.0
#	found xfce4-notes-plugin version: 1.4.1
#	found xfce4-notes-plugin version: 1.4
#	found xfce4-notes-plugin version: 1.6.0
#	found xfce4-notes-plugin version: 1.6.1
#	found xfce4-notes-plugin version: 1.6.2
#	found xfce4-notes-plugin version: 1.6.3
#	found xfce4-notes-plugin version: 1.6.4
#	found xfce4-notes-plugin version: 1.7.0
#	found xfce4-notes-plugin version: 1.7.1
#	found xfce4-notes-plugin version: 1.7.2
#	found xfce4-notes-plugin version: 1.7.3
#	found xfce4-notes-plugin version: 1.7.4
#	found xfce4-notes-plugin version: 1.7.6
#	found xfce4-notes-plugin version: 1.7.7
#	found xfce4-notes-plugin version: 1.8.0
#	found xfce4-notes-plugin version: 1.8.1
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.1.0
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.2.0
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.2.1
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.2.2
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.2.3
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.2.4
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.2.5
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.3.0
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.3.1
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.3.2
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.3.3
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.3.4
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.3.5
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.4.0
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.4.1
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.4.2
#	found xfce4-pulseaudio-plugin version: xfce4-pulseaudio-plugin-0.4.3
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin.nix 
   git commit -m 'xfce.xfce4-notes-plugin: 1.7.7 -> 1.8.1'
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix 
   git commit -m 'xfce.xfce4-pulseaudio-plugin: 0.4.2 -> 0.4.3'

# xfce4-screenshooter-1.9.5
# Listing tags for xfce4-screenshooter at git://git.xfce.org/apps/xfce4-screenshooter
#	found xfce4-screenshooter version: 1.1.0
#	found xfce4-screenshooter version: 1.2.0
#	found xfce4-screenshooter version: 1.3.0
#	found xfce4-screenshooter version: 1.3.1
#	found xfce4-screenshooter version: 1.3.2
#	found xfce4-screenshooter version: 1.3.9.0
#	found xfce4-screenshooter version: 1.3.9.1
#	found xfce4-screenshooter version: 1.4.0
#	found xfce4-screenshooter version: 1.4.90
#	found xfce4-screenshooter version: 1.5.0
#	found xfce4-screenshooter version: 1.6.0
#	found xfce4-screenshooter version: xfce4-screenshooter-1.7.9
#	found xfce4-screenshooter version: xfce4-screenshooter-1.8.0
#	found xfce4-screenshooter version: xfce4-screenshooter-1.8.1
#	found xfce4-screenshooter version: xfce4-screenshooter-1.8.2
#	found xfce4-screenshooter version: xfce4-screenshooter-1.8.99
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.0
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.1
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.2
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.3
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.4
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.5
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.6
#	found xfce4-screenshooter version: xfce4-screenshooter-1.9.7
#   use potential development version: xfce4-screenshooter-1.9.7
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix 
   git commit -m 'xfce.xfce4-screenshooter: 1.9.5 -> 1.9.7'

# xfce4-sensors-plugin-1.2.6
# Listing versions for xfce4-sensors-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-sensors-plugin

# xfce4-session-4.14.0
# Listing tags for xfce4-session at git://git.xfce.org/xfce/xfce4-session

# xfce4-settings-4.14.0
# Listing tags for xfce4-settings at git://git.xfce.org/xfce/xfce4-settings
#	found xfce4-session version: BMEURER_20030707
#	found xfce4-session version: xfce-4.0rc1
#	found xfce4-session version: xfce-4.14.0
#	found xfce4-session version: xfce-4.14pre1
#	found xfce4-session version: xfce-4.14pre2
#	found xfce4-session version: xfce-4.14pre3
#	found xfce4-session version: xfce-4.2.0
#	found xfce4-session version: xfce-4.2.1
#	found xfce4-session version: xfce-4.2.1.1
#	found xfce4-session version: xfce-4.2.2
#	found xfce4-session version: xfce-4.2.3
#	found xfce4-session version: xfce-4.2.4
#	found xfce4-session version: xfce-4.2beta1
#	found xfce4-session version: xfce-4.2beta2
#	found xfce4-session version: xfce-4.2rc1
#	found xfce4-session version: xfce-4.2rc2
#	found xfce4-session version: xfce-4.2rc3
#	found xfce4-session version: xfce-4.4.0
#	found xfce4-session version: xfce-4.4.1
#	found xfce4-session version: xfce-4.4.2
#	found xfce4-session version: xfce-4.4.3
#	found xfce4-session version: xfce-4.4beta1
#	found xfce4-session version: xfce-4.4beta2
#	found xfce4-session version: xfce-4.4rc1
#	found xfce4-session version: xfce-4.4rc2
#	found xfce4-session version: xfce-4.6.0
#	found xfce4-session version: xfce-4.6.1
#	found xfce4-session version: xfce-4.6.2
#	found xfce4-session version: xfce-4.6alpha
#	found xfce4-session version: xfce-4.6beta1
#	found xfce4-session version: xfce-4.6beta2
#	found xfce4-session version: xfce-4.6beta3
#	found xfce4-session version: xfce-4.6rc1
#	found xfce4-session version: xfce4-session-4.1.10
#	found xfce4-session version: xfce4-session-4.1.15
#	found xfce4-session version: xfce4-session-4.10.0
#	found xfce4-session version: xfce4-session-4.10.1
#	found xfce4-session version: xfce4-session-4.11.0
#	found xfce4-session version: xfce4-session-4.11.1
#	found xfce4-session version: xfce4-session-4.12.0
#	found xfce4-session version: xfce4-session-4.12.1
#	found xfce4-session version: xfce4-session-4.13.0
#	found xfce4-session version: xfce4-session-4.13.1
#	found xfce4-session version: xfce4-session-4.13.2
#	found xfce4-session version: xfce4-session-4.13.3
#	found xfce4-session version: xfce4-session-4.13.4
#	found xfce4-session version: xfce4-session-4.14.0
#	found xfce4-session version: xfce4-session-4.14.1
#	found xfce4-session version: xfce4-session-4.14.2
#	found xfce4-session version: xfce4-session-4.7.0
#	found xfce4-session version: xfce4-session-4.7.1
#	found xfce4-session version: xfce4-session-4.7.2
#	found xfce4-session version: xfce4-session-4.7.3
#	found xfce4-session version: xfce4-session-4.8.0
#	found xfce4-session version: xfce4-session-4.8.1
#	found xfce4-session version: xfce4-session-4.8.2
#	found xfce4-session version: xfce4-session-4.8.3
#	found xfce4-session version: xfce4-session-4.9.0
#	found xfce4-session version: xfce4-session-4.9.1
#	found xfce4-session version: xfce4-session-4.9.2
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/xfce4-session/default.nix 
   git commit -m 'xfce.xfce4-session: 4.14.0 -> 4.14.2'

# xfce4-systemload-plugin-1.1.2
# Listing versions for xfce4-systemload-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-systemload-plugin
#	found xfce4-settings version: xfce-4.14.0
#	found xfce4-settings version: xfce-4.14pre1
#	found xfce4-settings version: xfce-4.14pre2
#	found xfce4-settings version: xfce-4.14pre3
#	found xfce4-settings version: xfce-4.6.0
#	found xfce4-settings version: xfce-4.6.1
#	found xfce4-settings version: xfce-4.6.2
#	found xfce4-settings version: xfce-4.6.3
#	found xfce4-settings version: xfce-4.6.4
#	found xfce4-settings version: xfce-4.6.5
#	found xfce4-settings version: xfce-4.6alpha
#	found xfce4-settings version: xfce-4.6beta1
#	found xfce4-settings version: xfce-4.6beta2
#	found xfce4-settings version: xfce-4.6beta3
#	found xfce4-settings version: xfce-4.6rc1
#	found xfce4-settings version: xfce4-settings-4.10.0
#	found xfce4-settings version: xfce4-settings-4.10.1
#	found xfce4-settings version: xfce4-settings-4.11.0
#	found xfce4-settings version: xfce4-settings-4.11.1
#	found xfce4-settings version: xfce4-settings-4.11.2
#	found xfce4-settings version: xfce4-settings-4.11.3
#	found xfce4-settings version: xfce4-settings-4.11.4
#	found xfce4-settings version: xfce4-settings-4.12.0
#	found xfce4-settings version: xfce4-settings-4.12.1
#	found xfce4-settings version: xfce4-settings-4.12.2
#	found xfce4-settings version: xfce4-settings-4.12.3
#	found xfce4-settings version: xfce4-settings-4.12.4
#	found xfce4-settings version: xfce4-settings-4.13.0
#	found xfce4-settings version: xfce4-settings-4.13.1
#	found xfce4-settings version: xfce4-settings-4.13.2
#	found xfce4-settings version: xfce4-settings-4.13.3
#	found xfce4-settings version: xfce4-settings-4.13.4
#	found xfce4-settings version: xfce4-settings-4.13.5
#	found xfce4-settings version: xfce4-settings-4.13.6
#	found xfce4-settings version: xfce4-settings-4.13.7
#	found xfce4-settings version: xfce4-settings-4.13.8
#	found xfce4-settings version: xfce4-settings-4.14.0
#	found xfce4-settings version: xfce4-settings-4.14.1
#	found xfce4-settings version: xfce4-settings-4.14.2
#	found xfce4-settings version: xfce4-settings-4.14.3
#	found xfce4-settings version: xfce4-settings-4.15.0
#	found xfce4-settings version: xfce4-settings-4.7.0
#	found xfce4-settings version: xfce4-settings-4.7.1
#	found xfce4-settings version: xfce4-settings-4.7.2
#	found xfce4-settings version: xfce4-settings-4.7.3
#	found xfce4-settings version: xfce4-settings-4.7.4
#	found xfce4-settings version: xfce4-settings-4.7.5
#	found xfce4-settings version: xfce4-settings-4.7.6
#	found xfce4-settings version: xfce4-settings-4.7.7
#	found xfce4-settings version: xfce4-settings-4.8.0
#	found xfce4-settings version: xfce4-settings-4.8.1
#	found xfce4-settings version: xfce4-settings-4.8.2
#	found xfce4-settings version: xfce4-settings-4.8.3
#	found xfce4-settings version: xfce4-settings-4.9.0
#	found xfce4-settings version: xfce4-settings-4.9.1
#	found xfce4-settings version: xfce4-settings-4.9.2
#	found xfce4-settings version: xfce4-settings-4.9.3
#	found xfce4-settings version: xfce4-settings-4.9.4
#	found xfce4-settings version: xfce4-settings-4.9.5
#   skip development version: xfce4-settings-4.15.0
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/xfce4-settings/default.nix 
   git commit -m 'xfce.xfce4-settings: 4.14.0 -> 4.14.3'

# xfce4-taskmanager-1.2.2
# Listing tags for xfce4-taskmanager at git://git.xfce.org/apps/xfce4-taskmanager
#	found xfce4-sensors-plugin version: 0.10.0
#	found xfce4-sensors-plugin version: 0.10.99.2
#	found xfce4-sensors-plugin version: 0.10.99.3
#	found xfce4-sensors-plugin version: 0.10.99.6
#	found xfce4-sensors-plugin version: 0.7.0
#	found xfce4-sensors-plugin version: 0.9.0
#	found xfce4-sensors-plugin version: 1.0.0
#	found xfce4-sensors-plugin version: 1.2.0
#	found xfce4-sensors-plugin version: 1.2.1
#	found xfce4-sensors-plugin version: 1.2.2
#	found xfce4-sensors-plugin version: 1.2.3
#	found xfce4-sensors-plugin version: 1.2.4
#	found xfce4-sensors-plugin version: 1.2.5
#	found xfce4-sensors-plugin version: 1.2.6
#	found xfce4-sensors-plugin version: 1.2.97
#	found xfce4-sensors-plugin version: 1.2.98
#	found xfce4-sensors-plugin version: 1.3.0
#	found xfce4-sensors-plugin version: 1.3.90
#	found xfce4-sensors-plugin version: 1.3.92
#   skip development version: xfce4-sensors-plugin-1.3.92
#   skip development version: xfce4-sensors-plugin-1.3.90
#   skip development version: xfce4-sensors-plugin-1.3.0
#   skip development version: xfce4-sensors-plugin-1.2.98
#   skip development version: xfce4-sensors-plugin-1.2.97
#	found xfce4-taskmanager version: 0.3.2
#	found xfce4-taskmanager version: 0.4.0
#	found xfce4-taskmanager version: 0.4.1
#	found xfce4-taskmanager version: 0.5.90
#	found xfce4-taskmanager version: 0.5.91
#	found xfce4-taskmanager version: 0.5.92
#	found xfce4-taskmanager version: 1.0.0
#	found xfce4-taskmanager version: start
#	found xfce4-taskmanager version: xfce4-taskmanager-1.0.1
#	found xfce4-taskmanager version: xfce4-taskmanager-1.1.0
#	found xfce4-taskmanager version: xfce4-taskmanager-1.2.0
#	found xfce4-taskmanager version: xfce4-taskmanager-1.2.1
#	found xfce4-taskmanager version: xfce4-taskmanager-1.2.2
#	found xfce4-taskmanager version: xfce4-taskmanager-1.2.3

   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix 
   git commit -m 'xfce.xfce4-taskmanager: 1.2.2 -> 1.2.3'
# xfce4-timer-plugin-1.6.0
# Listing versions for xfce4-timer-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-timer-plugin
#	found xfce4-systemload-plugin version: 0.4.0
#	found xfce4-systemload-plugin version: 0.4.1
#	found xfce4-systemload-plugin version: 0.4.2
#	found xfce4-systemload-plugin version: 1.0.0
#	found xfce4-systemload-plugin version: 1.1.0
#	found xfce4-systemload-plugin version: 1.1.1
#	found xfce4-systemload-plugin version: 1.1.2
#	found xfce4-systemload-plugin version: 1.1.99
#	found xfce4-systemload-plugin version: 1.2.0
#	found xfce4-systemload-plugin version: 1.2.1
#	found xfce4-systemload-plugin version: 1.2.2
#	found xfce4-systemload-plugin version: 1.2.3

# xfce4-vala-panel-appmenu-plugin-0.6.94
# Listing tags for xfce4-vala-panel-appmenu-plugin at https://github.com/rilian-la-te/vala-panel-appmenu
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin.nix 
   git commit -m 'xfce.xfce4-systemload-plugin: 1.1.2 -> 1.2.3'
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+14.04.20140311-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+14.04.20140319-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+14.04.20140328-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+14.04.20140403-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+14.10.20140618-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+14.10.20140716-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.0.0+15.04.20150118-0ubuntu1
#	found xfce4-vala-panel-appmenu-plugin version: 0.1.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.1.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.2
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.3
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.4
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.4.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.5
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.6
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.6.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.6.2
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.7
#	found xfce4-vala-panel-appmenu-plugin version: 0.2.8
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.2
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.3
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.4
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.5
#	found xfce4-vala-panel-appmenu-plugin version: 0.3.6
#	found xfce4-vala-panel-appmenu-plugin version: 0.4.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.4.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.4.2
#	found xfce4-vala-panel-appmenu-plugin version: 0.4.3
#	found xfce4-vala-panel-appmenu-plugin version: 0.4.4
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.2
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.3
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.4
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.5
#	found xfce4-vala-panel-appmenu-plugin version: 0.5.6
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.80
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.90
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.91
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.92
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.93
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.94
#	found xfce4-vala-panel-appmenu-plugin version: 0.6.95
#	found xfce4-vala-panel-appmenu-plugin version: 0.7.0
#	found xfce4-vala-panel-appmenu-plugin version: 0.7.1
#	found xfce4-vala-panel-appmenu-plugin version: 0.7.2
#	found xfce4-vala-panel-appmenu-plugin version: 0.7.3
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.7.3
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.7.2
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.7.1
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.7.0
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.6.95
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.6.94
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.6.93
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.6.92
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.6.91
#   skip development version: xfce4-vala-panel-appmenu-plugin-0.6.90
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix 
   git commit -m 'xfce.xfce4-vala-panel-appmenu-plugin: 0.6.94 -> 0.6.80'

# xfce4-verve-plugin-2.0.0
# Listing tags for xfce4-verve-plugin at git://git.xfce.org/panel-plugins/xfce4-verve-plugin
#	found xfce4-verve-plugin version: 0.2
#	found xfce4-verve-plugin version: 0.3.3
#	found xfce4-verve-plugin version: 0.3.4
#	found xfce4-verve-plugin version: 0.3.5
#	found xfce4-verve-plugin version: 0.3.6
#	found xfce4-verve-plugin version: 1.0.0
#	found xfce4-verve-plugin version: 1.1.0
#	found xfce4-verve-plugin version: 1.1.1
#	found xfce4-verve-plugin version: 2.0.0
#	found xfce4-verve-plugin version: xfce4-verve-plugin-1.0.1

# xfce4-volumed-0.1.13
# Listing versions for xfce4-volumed at https://archive.xfce.org/src/apps/xfce4-volumed

# xfce4-volumed-pulse-0.2.3
# Listing tags for xfce4-volumed-pulse at git://git.xfce.org/apps/xfce4-volumed-pulse
#	found xfce4-timer-plugin version: 0.5.1
#	found xfce4-timer-plugin version: 0.5
#	found xfce4-timer-plugin version: 0.6.1
#	found xfce4-timer-plugin version: 0.6.2
#	found xfce4-timer-plugin version: 0.6.3
#	found xfce4-timer-plugin version: 0.6.4
#	found xfce4-timer-plugin version: 0.6
#	found xfce4-timer-plugin version: 1.0.0
#	found xfce4-timer-plugin version: 1.0.2
#	found xfce4-timer-plugin version: 1.5.0
#	found xfce4-timer-plugin version: 1.6.0
#	found xfce4-timer-plugin version: 1.7.0
#   skip development version: xfce4-timer-plugin-1.7.0
#	found xfce4-volumed-pulse version: xfce4-volumed-pulse-0.2.0
#	found xfce4-volumed-pulse version: xfce4-volumed-pulse-0.2.1
#	found xfce4-volumed-pulse version: xfce4-volumed-pulse-0.2.2
#	found xfce4-volumed-pulse version: xfce4-volumed-pulse-0.2.3

# xfce4-weather-plugin-0.8.10
# Listing versions for xfce4-weather-plugin at https://archive.xfce.org/src/panel-plugins/xfce4-weather-plugin

# xfce4-whiskermenu-plugin-2.4.3
# Listing tags for xfce4-whiskermenu-plugin at git://git.xfce.org/panel-plugins/xfce4-whiskermenu-plugin

# xfce4-windowck-plugin-0.4.4
# Listing tags for xfce4-windowck-plugin at https://github.com/cedl38/xfce4-windowck-plugin
#	found xfce4-volumed version: 0.1.10
#	found xfce4-volumed version: 0.1.11
#	found xfce4-volumed version: 0.1.12
#	found xfce4-volumed version: 0.1.13
#	found xfce4-volumed version: 0.1.4
#	found xfce4-volumed version: 0.1.5
#	found xfce4-volumed version: 0.1.6
#	found xfce4-volumed version: 0.1.7
#	found xfce4-volumed version: 0.1.8
#	found xfce4-volumed version: 0.1.9
#   skip development version: xfce4-volumed-0.1.13
#   skip development version: xfce4-volumed-0.1.12
#   skip development version: xfce4-volumed-0.1.11
#   skip development version: xfce4-volumed-0.1.10
#   skip development version: xfce4-volumed-0.1.9
#   skip development version: xfce4-volumed-0.1.8
#   skip development version: xfce4-volumed-0.1.7
#   skip development version: xfce4-volumed-0.1.6
#   skip development version: xfce4-volumed-0.1.5
#   skip development version: xfce4-volumed-0.1.4

# xfce4-xkb-plugin-0.8.1
# Listing tags for xfce4-xkb-plugin at git://git.xfce.org/panel-plugins/xfce4-xkb-plugin
#	found xfce4-whiskermenu-plugin version: v1.0.0
#	found xfce4-whiskermenu-plugin version: v1.0.1
#	found xfce4-whiskermenu-plugin version: v1.0.2
#	found xfce4-whiskermenu-plugin version: v1.0.3
#	found xfce4-whiskermenu-plugin version: v1.1.0
#	found xfce4-whiskermenu-plugin version: v1.1.1
#	found xfce4-whiskermenu-plugin version: v1.2.0
#	found xfce4-whiskermenu-plugin version: v1.2.1
#	found xfce4-whiskermenu-plugin version: v1.2.2
#	found xfce4-whiskermenu-plugin version: v1.3.0
#	found xfce4-whiskermenu-plugin version: v1.3.1
#	found xfce4-whiskermenu-plugin version: v1.3.2
#	found xfce4-whiskermenu-plugin version: v1.4.0
#	found xfce4-whiskermenu-plugin version: v1.4.1
#	found xfce4-whiskermenu-plugin version: v1.4.2
#	found xfce4-whiskermenu-plugin version: v1.4.3
#	found xfce4-whiskermenu-plugin version: v1.5.0
#	found xfce4-whiskermenu-plugin version: v1.5.1
#	found xfce4-whiskermenu-plugin version: v1.5.2
#	found xfce4-whiskermenu-plugin version: v1.5.3
#	found xfce4-whiskermenu-plugin version: v1.6.0
#	found xfce4-whiskermenu-plugin version: v1.6.1
#	found xfce4-whiskermenu-plugin version: v1.6.2
#	found xfce4-whiskermenu-plugin version: v1.7.0
#	found xfce4-whiskermenu-plugin version: v1.7.1
#	found xfce4-whiskermenu-plugin version: v1.7.2
#	found xfce4-whiskermenu-plugin version: v1.7.3
#	found xfce4-whiskermenu-plugin version: v1.7.4
#	found xfce4-whiskermenu-plugin version: v1.7.5
#	found xfce4-whiskermenu-plugin version: v2.0.0
#	found xfce4-whiskermenu-plugin version: v2.0.1
#	found xfce4-whiskermenu-plugin version: v2.0.2
#	found xfce4-whiskermenu-plugin version: v2.0.3
#	found xfce4-whiskermenu-plugin version: v2.1.0
#	found xfce4-whiskermenu-plugin version: v2.1.1
#	found xfce4-whiskermenu-plugin version: v2.1.2
#	found xfce4-whiskermenu-plugin version: v2.1.3
#	found xfce4-whiskermenu-plugin version: v2.1.4
#	found xfce4-whiskermenu-plugin version: v2.1.5
#	found xfce4-whiskermenu-plugin version: v2.1.6
#	found xfce4-whiskermenu-plugin version: v2.1.7
#	found xfce4-whiskermenu-plugin version: v2.2.0
#	found xfce4-whiskermenu-plugin version: v2.2.1
#	found xfce4-whiskermenu-plugin version: v2.3.0
#	found xfce4-whiskermenu-plugin version: v2.3.1
#	found xfce4-whiskermenu-plugin version: v2.3.2
#	found xfce4-whiskermenu-plugin version: v2.3.3
#	found xfce4-whiskermenu-plugin version: v2.3.4
#	found xfce4-whiskermenu-plugin version: v2.3.5
#	found xfce4-whiskermenu-plugin version: v2.4.0
#	found xfce4-whiskermenu-plugin version: v2.4.1
#	found xfce4-whiskermenu-plugin version: v2.4.2
#	found xfce4-whiskermenu-plugin version: v2.4.3
#	found xfce4-windowck-plugin version: v0.0.2
#	found xfce4-windowck-plugin version: v0.1.0
#	found xfce4-windowck-plugin version: v0.1.1
#	found xfce4-windowck-plugin version: v0.1.2
#	found xfce4-windowck-plugin version: v0.1.3
#	found xfce4-windowck-plugin version: v0.2.0
#	found xfce4-windowck-plugin version: v0.2.1
#	found xfce4-windowck-plugin version: v0.2.2
#	found xfce4-windowck-plugin version: v0.2.3
#	found xfce4-windowck-plugin version: v0.2.4
#	found xfce4-windowck-plugin version: v0.2.5
#	found xfce4-windowck-plugin version: v0.3.0
#	found xfce4-windowck-plugin version: v0.3.1
#	found xfce4-windowck-plugin version: v0.4.0
#	found xfce4-windowck-plugin version: v0.4.1
#	found xfce4-windowck-plugin version: v0.4.2
#	found xfce4-windowck-plugin version: v0.4.3
#	found xfce4-windowck-plugin version: v0.4.4
#	found xfce4-windowck-plugin version: v0.4.5
#	found xfce4-windowck-plugin version: v0.4.6
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin.nix 
   git commit -m 'xfce.xfce4-windowck-plugin: 0.4.4 -> 0.4.6'

# xfconf-4.14.1
# Listing tags for xfconf at git://git.xfce.org/xfce/xfconf
#	found xfce4-xkb-plugin version: 0.4.3
#	found xfce4-xkb-plugin version: 0.5.0
#	found xfce4-xkb-plugin version: 0.5.1
#	found xfce4-xkb-plugin version: 0.5.2
#	found xfce4-xkb-plugin version: 0.5.3
#	found xfce4-xkb-plugin version: 0.5.3.1
#	found xfce4-xkb-plugin version: 0.5.3.2
#	found xfce4-xkb-plugin version: 0.5.3.3
#	found xfce4-xkb-plugin version: 0.5.4.0
#	found xfce4-xkb-plugin version: 0.5.4.1
#	found xfce4-xkb-plugin version: 0.5.4.2
#	found xfce4-xkb-plugin version: 0.5.4.3
#	found xfce4-xkb-plugin version: 0.5.5
#	found xfce4-xkb-plugin version: 0.5.6
#	found xfce4-xkb-plugin version: 0.7.0
#	found xfce4-xkb-plugin version: 0.7.1
#	found xfce4-xkb-plugin version: 0.8.0
#	found xfce4-xkb-plugin version: 0.8.1
#	found xfce4-xkb-plugin version: SASOILIEV-V0.3.3-PRE_XFCE4_4
#	found xfce4-xkb-plugin version: V0.2.1
#	found xfce4-xkb-plugin version: V0.4.2

# xfdashboard-0.7.5
# Listing tags for xfdashboard at git://git.xfce.org/apps/xfdashboard
#	found xfconf version: xfce-4.14.0
#	found xfconf version: xfce-4.14pre1
#	found xfconf version: xfce-4.14pre2
#	found xfconf version: xfce-4.14pre3
#	found xfconf version: xfce-4.6.0
#	found xfconf version: xfce-4.6.1
#	found xfconf version: xfce-4.6.2
#	found xfconf version: xfce-4.6alpha
#	found xfconf version: xfce-4.6beta1
#	found xfconf version: xfce-4.6beta2
#	found xfconf version: xfce-4.6beta3
#	found xfconf version: xfce-4.6rc1
#	found xfconf version: xfconf-4.10.0
#	found xfconf version: xfconf-4.11.0
#	found xfconf version: xfconf-4.12.0
#	found xfconf version: xfconf-4.12.1
#	found xfconf version: xfconf-4.13.0
#	found xfconf version: xfconf-4.13.1
#	found xfconf version: xfconf-4.13.2
#	found xfconf version: xfconf-4.13.3
#	found xfconf version: xfconf-4.13.4
#	found xfconf version: xfconf-4.13.5
#	found xfconf version: xfconf-4.13.6
#	found xfconf version: xfconf-4.13.7
#	found xfconf version: xfconf-4.13.8
#	found xfconf version: xfconf-4.14.0
#	found xfconf version: xfconf-4.14.1
#	found xfconf version: xfconf-4.7.0
#	found xfconf version: xfconf-4.7.1
#	found xfconf version: xfconf-4.7.2
#	found xfconf version: xfconf-4.7.3
#	found xfconf version: xfconf-4.7.4
#	found xfconf version: xfconf-4.7.5
#	found xfconf version: xfconf-4.8.0
#	found xfconf version: xfconf-4.8.1
#	found xfconf version: xfconf-4.9.0
#	found xfconf version: xfconf-4.9.1

# xfdesktop-4.14.1
# Listing tags for xfdesktop at git://git.xfce.org/xfce/xfdesktop

# xfwm4-4.14.0
# Listing tags for xfwm4 at git://git.xfce.org/xfce/xfwm4
#	found xfdashboard version: 0.1.0
#	found xfdashboard version: 0.1.1
#	found xfdashboard version: 0.1.2
#	found xfdashboard version: 0.1.3
#	found xfdashboard version: 0.1.4
#	found xfdashboard version: 0.1.5
#	found xfdashboard version: 0.1.6
#	found xfdashboard version: 0.1.90
#	found xfdashboard version: 0.1.91
#	found xfdashboard version: 0.1.92
#	found xfdashboard version: 0.2.0
#	found xfdashboard version: 0.2.1
#	found xfdashboard version: 0.2.2
#	found xfdashboard version: 0.2.3
#	found xfdashboard version: 0.3.0
#	found xfdashboard version: 0.3.1
#	found xfdashboard version: 0.3.2
#	found xfdashboard version: 0.3.3
#	found xfdashboard version: 0.3.4
#	found xfdashboard version: 0.3.5
#	found xfdashboard version: 0.3.6
#	found xfdashboard version: 0.3.7
#	found xfdashboard version: 0.3.8
#	found xfdashboard version: 0.3.9
#	found xfdashboard version: 0.3.90
#	found xfdashboard version: 0.3.91
#	found xfdashboard version: 0.4.0
#	found xfdashboard version: 0.4.1
#	found xfdashboard version: 0.4.2
#	found xfdashboard version: 0.5.0
#	found xfdashboard version: 0.5.1
#	found xfdashboard version: 0.5.2
#	found xfdashboard version: 0.5.3
#	found xfdashboard version: 0.5.4
#	found xfdashboard version: 0.5.5
#	found xfdashboard version: 0.5.90
#	found xfdashboard version: 0.5.91
#	found xfdashboard version: 0.5.92
#	found xfdashboard version: 0.6.0
#	found xfdashboard version: 0.6.1
#	found xfdashboard version: 0.7.0
#	found xfdashboard version: 0.7.1
#	found xfdashboard version: 0.7.2
#	found xfdashboard version: 0.7.3
#	found xfdashboard version: 0.7.4
#	found xfdashboard version: 0.7.5
#	found xfdashboard version: 0.7.6
#	found xfdashboard version: 0.7.7
#   use potential development version: xfdashboard-0.7.7
   git add /alt/nixpkgs/pkgs/desktops/xfce/applications/xfdashboard/default.nix 
   git commit -m 'xfce.xfdashboard: 0.7.5 -> 0.7.7'
#	found xfdesktop version: beta1
#	found xfdesktop version: xfce-4.0.0
#	found xfdesktop version: xfce-4.0.1
#	found xfdesktop version: xfce-4.0.2
#	found xfdesktop version: xfce-4.0.3
#	found xfdesktop version: xfce-4.0.4
#	found xfdesktop version: xfce-4.0.5
#	found xfdesktop version: xfce-4.0.6
#	found xfdesktop version: xfce-4.0beta2
#	found xfdesktop version: xfce-4.0rc1
#	found xfdesktop version: xfce-4.0rc2
#	found xfdesktop version: xfce-4.0rc3
#	found xfdesktop version: xfce-4.0rc4
#	found xfdesktop version: xfce-4.14.0
#	found xfdesktop version: xfce-4.14pre1
#	found xfdesktop version: xfce-4.14pre2
#	found xfdesktop version: xfce-4.14pre3
#	found xfdesktop version: xfce-4.2.0
#	found xfdesktop version: xfce-4.2.1
#	found xfdesktop version: xfce-4.2.1.1
#	found xfdesktop version: xfce-4.2.2
#	found xfdesktop version: xfce-4.2.3
#	found xfdesktop version: xfce-4.2.4
#	found xfdesktop version: xfce-4.2beta1
#	found xfdesktop version: xfce-4.2beta2
#	found xfdesktop version: xfce-4.2rc1
#	found xfdesktop version: xfce-4.2rc2
#	found xfdesktop version: xfce-4.2rc3
#	found xfdesktop version: xfce-4.4.0
#	found xfdesktop version: xfce-4.4.1
#	found xfdesktop version: xfce-4.4.2
#	found xfdesktop version: xfce-4.4.3
#	found xfdesktop version: xfce-4.4beta1
#	found xfdesktop version: xfce-4.4beta2
#	found xfdesktop version: xfce-4.4rc1
#	found xfdesktop version: xfce-4.4rc2
#	found xfdesktop version: xfce-4.6.0
#	found xfdesktop version: xfce-4.6.1
#	found xfdesktop version: xfce-4.6.2
#	found xfdesktop version: xfce-4.6alpha
#	found xfdesktop version: xfce-4.6beta1
#	found xfdesktop version: xfce-4.6beta2
#	found xfdesktop version: xfce-4.6beta3
#	found xfdesktop version: xfce-4.6rc1
#	found xfdesktop version: xfdesktop-4.10.0
#	found xfdesktop version: xfdesktop-4.10.1
#	found xfdesktop version: xfdesktop-4.10.2
#	found xfdesktop version: xfdesktop-4.10.3
#	found xfdesktop version: xfdesktop-4.11.0
#	found xfdesktop version: xfdesktop-4.11.1
#	found xfdesktop version: xfdesktop-4.11.2
#	found xfdesktop version: xfdesktop-4.11.3
#	found xfdesktop version: xfdesktop-4.11.4
#	found xfdesktop version: xfdesktop-4.11.5
#	found xfdesktop version: xfdesktop-4.11.6
#	found xfdesktop version: xfdesktop-4.11.7
#	found xfdesktop version: xfdesktop-4.11.8
#	found xfdesktop version: xfdesktop-4.12.0
#	found xfdesktop version: xfdesktop-4.12.1
#	found xfdesktop version: xfdesktop-4.12.2
#	found xfdesktop version: xfdesktop-4.12.3
#	found xfdesktop version: xfdesktop-4.12.4
#	found xfdesktop version: xfdesktop-4.12.5
#	found xfdesktop version: xfdesktop-4.13.0
#	found xfdesktop version: xfdesktop-4.13.1
#	found xfdesktop version: xfdesktop-4.13.2
#	found xfdesktop version: xfdesktop-4.13.3
#	found xfdesktop version: xfdesktop-4.13.4
#	found xfdesktop version: xfdesktop-4.13.5
#	found xfdesktop version: xfdesktop-4.13.6
#	found xfdesktop version: xfdesktop-4.14.0
#	found xfdesktop version: xfdesktop-4.14.1
#	found xfdesktop version: xfdesktop-4.14.2
#	found xfdesktop version: xfdesktop-4.7.0
#	found xfdesktop version: xfdesktop-4.7.1
#	found xfdesktop version: xfdesktop-4.7.2
#	found xfdesktop version: xfdesktop-4.7.3
#	found xfdesktop version: xfdesktop-4.7.4
#	found xfdesktop version: xfdesktop-4.7.5
#	found xfdesktop version: xfdesktop-4.8.0
#	found xfdesktop version: xfdesktop-4.8.1
#	found xfdesktop version: xfdesktop-4.8.2
#	found xfdesktop version: xfdesktop-4.8.3
#	found xfdesktop version: xfdesktop-4.9.0
#	found xfdesktop version: xfdesktop-4.9.1
#	found xfdesktop version: xfdesktop-4.9.2
#	found xfdesktop version: xfdesktop-4.9.3
#	found xfwm4 version: beta1
#	found xfwm4 version: start
#	found xfwm4 version: xfce-4.0.0
#	found xfwm4 version: xfce-4.0.1
#	found xfwm4 version: xfce-4.0.2
#	found xfwm4 version: xfce-4.0.3
#	found xfwm4 version: xfce-4.0.3.1
#	found xfwm4 version: xfce-4.0.4
#	found xfwm4 version: xfce-4.0.5
#	found xfwm4 version: xfce-4.0.6
#	found xfwm4 version: xfce-4.0beta2
#	found xfwm4 version: xfce-4.0rc1
#	found xfwm4 version: xfce-4.0rc2
#	found xfwm4 version: xfce-4.0rc3
#	found xfwm4 version: xfce-4.0rc4
#	found xfwm4 version: xfce-4.14.0
#	found xfwm4 version: xfce-4.14.1
#	found xfwm4 version: xfce-4.14pre1
#	found xfwm4 version: xfce-4.14pre2
#	found xfwm4 version: xfce-4.14pre3
#	found xfwm4 version: xfce-4.2.0
#	found xfwm4 version: xfce-4.2.1
#	found xfwm4 version: xfce-4.2.1.1
#	found xfwm4 version: xfce-4.2.2
#	found xfwm4 version: xfce-4.2.3
#	found xfwm4 version: xfce-4.2.3.1
#	found xfwm4 version: xfce-4.2.3.2
#	found xfwm4 version: xfce-4.2.4
#	found xfwm4 version: xfce-4.2beta1
#	found xfwm4 version: xfce-4.2beta2
#	found xfwm4 version: xfce-4.2rc1
#	found xfwm4 version: xfce-4.2rc2
#	found xfwm4 version: xfce-4.2rc3
#	found xfwm4 version: xfce-4.4.0
#	found xfwm4 version: xfce-4.4.1
#	found xfwm4 version: xfce-4.4.2
#	found xfwm4 version: xfce-4.4.3
#	found xfwm4 version: xfce-4.4beta1
#	found xfwm4 version: xfce-4.4beta2
#	found xfwm4 version: xfce-4.4rc1
#	found xfwm4 version: xfce-4.4rc2
#	found xfwm4 version: xfce-4.6.0
#	found xfwm4 version: xfce-4.6.1
#	found xfwm4 version: xfce-4.6.2
#	found xfwm4 version: xfce-4.6alpha
#	found xfwm4 version: xfce-4.6beta1
#	found xfwm4 version: xfce-4.6beta2
#	found xfwm4 version: xfce-4.6beta3
#	found xfwm4 version: xfce-4.6rc1
#	found xfwm4 version: xfwm4-4.10.0
#	found xfwm4 version: xfwm4-4.10.1
#	found xfwm4 version: xfwm4-4.11.0
#	found xfwm4 version: xfwm4-4.11.1
#	found xfwm4 version: xfwm4-4.11.2
#	found xfwm4 version: xfwm4-4.11.3
#	found xfwm4 version: xfwm4-4.12.0
#	found xfwm4 version: xfwm4-4.12.1
#	found xfwm4 version: xfwm4-4.12.2
#	found xfwm4 version: xfwm4-4.12.3
#	found xfwm4 version: xfwm4-4.12.4
#	found xfwm4 version: xfwm4-4.12.5
#	found xfwm4 version: xfwm4-4.13.0
#	found xfwm4 version: xfwm4-4.13.1
#	found xfwm4 version: xfwm4-4.13.2
#	found xfwm4 version: xfwm4-4.13.3
#	found xfwm4 version: xfwm4-4.13.4
#	found xfwm4 version: xfwm4-4.14.0
#	found xfwm4 version: xfwm4-4.7.0
#	found xfwm4 version: xfwm4-4.7.1
#	found xfwm4 version: xfwm4-4.7.2
#	found xfwm4 version: xfwm4-4.7.3
#	found xfwm4 version: xfwm4-4.7.4
#	found xfwm4 version: xfwm4-4.8.0
#	found xfwm4 version: xfwm4-4.8.1
#	found xfwm4 version: xfwm4-4.8.2
#	found xfwm4 version: xfwm4-4.8.3
#	found xfwm4 version: xfwm4-4.9.0
#	found xfwm4 version: xfwm4-4.9.1
   git add /alt/nixpkgs/pkgs/desktops/xfce/core/xfdesktop/default.nix 
   git commit -m 'xfce.xfdesktop: 4.14.1 -> 4.14.2'

# xfwm4-themes-4.10.0
# Listing versions for xfwm4-themes at https://archive.xfce.org/src/art/xfwm4-themes
#	found xfce4-weather-plugin version: 0.10.0
#	found xfce4-weather-plugin version: 0.10.1
#	found xfce4-weather-plugin version: 0.5.90.2
#	found xfce4-weather-plugin version: 0.5.99.1
#	found xfce4-weather-plugin version: 0.6.0
#	found xfce4-weather-plugin version: 0.6.1
#	found xfce4-weather-plugin version: 0.6.2
#	found xfce4-weather-plugin version: 0.6.3
#	found xfce4-weather-plugin version: 0.6.3
#	found xfce4-weather-plugin version: 0.6.4
#	found xfce4-weather-plugin version: 0.7.0
#	found xfce4-weather-plugin version: 0.7.1
#	found xfce4-weather-plugin version: 0.7.2
#	found xfce4-weather-plugin version: 0.7.3
#	found xfce4-weather-plugin version: 0.7.4
#	found xfce4-weather-plugin version: 0.8.0
#	found xfce4-weather-plugin version: 0.8.1
#	found xfce4-weather-plugin version: 0.8.10
#	found xfce4-weather-plugin version: 0.8.11
#	found xfce4-weather-plugin version: 0.8.2
#	found xfce4-weather-plugin version: 0.8.3
#	found xfce4-weather-plugin version: 0.8.4
#	found xfce4-weather-plugin version: 0.8.5
#	found xfce4-weather-plugin version: 0.8.6
#	found xfce4-weather-plugin version: 0.8.7
#	found xfce4-weather-plugin version: 0.8.8
#	found xfce4-weather-plugin version: 0.8.9
#	found xfce4-weather-plugin version: 0.9.0
#	found xfce4-weather-plugin version: 0.9.1
   git add /alt/nixpkgs/pkgs/desktops/xfce/panel-plugins/xfce4-weather-plugin.nix 
   git commit -m 'xfce.xfce4-weather-plugin: 0.8.10 -> 0.10.1'


#	found xfwm4-themes version: 3.99.1
#	found xfwm4-themes version: 3.99.2
#	found xfwm4-themes version: 3.99.3
#	found xfwm4-themes version: 3.99.4
#	found xfwm4-themes version: 4.0.0
#	found xfwm4-themes version: 4.0.3
#	found xfwm4-themes version: 4.0.4
#	found xfwm4-themes version: 4.0.5
#	found xfwm4-themes version: 4.0.6
#	found xfwm4-themes version: 4.1.90
#	found xfwm4-themes version: 4.1.91
#	found xfwm4-themes version: 4.1.99.1
#	found xfwm4-themes version: 4.1.99.2
#	found xfwm4-themes version: 4.1.99.3
#	found xfwm4-themes version: 4.10.0
#	found xfwm4-themes version: 4.2.0
#	found xfwm4-themes version: 4.2.0
#	found xfwm4-themes version: 4.2.1
#	found xfwm4-themes version: 4.2.2
#	found xfwm4-themes version: 4.2.3
#	found xfwm4-themes version: 4.2.4
#	found xfwm4-themes version: 4.3.90.1
#	found xfwm4-themes version: 4.3.90.2
#	found xfwm4-themes version: 4.3.99.1
#	found xfwm4-themes version: 4.3.99.2
#	found xfwm4-themes version: 4.4.0
#	found xfwm4-themes version: 4.4.1
#	found xfwm4-themes version: 4.4.2
#	found xfwm4-themes version: 4.4.2
#	found xfwm4-themes version: 4.4.3
#	found xfwm4-themes version: 4.4.3
#	found xfwm4-themes version: 4.5.90
#	found xfwm4-themes version: 4.5.91
#	found xfwm4-themes version: 4.5.92
#	found xfwm4-themes version: 4.5.93
#	found xfwm4-themes version: 4.5.99.1
#	found xfwm4-themes version: 4.6.0
```
