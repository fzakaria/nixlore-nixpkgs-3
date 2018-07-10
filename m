From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Tue, 10 Jul 2018 21:18:32 +0000
Message-ID: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

VLC 2.2.8 is vulnerable to arbitrary code, a PoC has been made public. The issue is fixed in VLC 3.0.3

Not that although the PoC has been tested on Windows, I could *crash* the currently installed version of VLC in NixOS. This makes me believe that it's just a matter of crafting an appropriate mkv file.

See http://seclists.org/fulldisclosure/2018/Jul/28

From the mailing list message:

> VLC media player through 2.2.8 is prone to a Use-After-Free (UAF) vulnerability. This issue allows
> an attacker to execute arbitrary code in the context of the logged-in user via crafted MKV files. Failed
> exploit attempts will likely result in denial of service conditions.
> Exploit can work on both 32 bits and 64 bits of VLC media player.

This vulnerability is not yet listed on VLC's website (https://www.videolan.org/security) but note that there are still other vulnerabilities that may grant an update to the latest (3.0.3) version.

### Steps to reproduce

1. generate the `poc.mkv` file with `python2` using the script from the mailing list (using a VM is *strongly* advised)
2. try to play the file with VLC 2.2.8
3. VLC crashes

This has been fixed in VLC 3.0.3

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132768.94d80eb7247"`
 - channels(user): `"nixpkgs-18.03.132821.56fad146a12"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```shell
$ vlc --version
VLC media player 2.2.8 Weatherwax (revision 2.2.7-14-g3cc1d8cba9)
VLC version 2.2.8 Weatherwax (2.2.7-14-g3cc1d8cba9)
Compiled by nixbld on  (Nov 21 2017 19:45:48)
Compiler: gcc version 7.3.0 (GCC)
This program comes with NO WARRANTY, to the extent permitted by law.
You may redistribute it under the terms of the GNU General Public License;
see the file named COPYING for details.
Written by the VideoLAN team; see the AUTHORS file.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43307
