From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 -> 2.27+fixes, 2.28?
Date: Sat, 24 Nov 2018 01:41:04 +0000
Message-ID: <46890.c441336254@nixpkgs.nixlore.dev>
In-Reply-To: <46890@nixpkgs.nixlore.dev>
References: <46890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46890#issuecomment-441336254
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dumping some notes here in case they are useful at all.

A simple reproducer for the above returns:

```
$ ./result
perror: getaddrinfo: Success
$ LD_LIBRARY_PATH="$(nix-build './.' -A libidn2.out --no-out-link)/lib" ./result
Host: българия.icom.museum
IPv4 address: 91.194.60.138 ((null))
```

Anything that bundles Electron prior to https://github.com/electron/electron/releases/tag/v2.0.8 segfaults immediately upon startup on glibc 2.28. That seems to include the current Slack version in nixpkgs, maybe some other things...

i686-linux stdenv doesn't appear to build with glibc 2.28, required adding an extra stage in stdenv to rebuild binutils with new glibc (instead the one from bootstrap tools) before they are used to build gcc...

Packages that I needed to patch so far:

- syslinux
- jfsutils
- reiserfsprogs
- squashfsTools
- qt5.qtbase *
- v4l_utils *
- parted
- ppp
- sharutils
- systemd
- findutils
- gzip
- bison2
- gnum4
- llvmPackages_5.compiler-rt
- gcc6
- gcc7

\* an official upstream update is available

On a more positive note my own, admittedly very simple, system would appear to be usable and the tested job in `release-small` and `release-combined` does pass under glibc 2.28.
