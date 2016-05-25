From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport facetimehd updates to 16.03
Date: Wed, 25 May 2016 20:32:37 +0000
Message-ID: <15708.c221698230@nixpkgs.nixlore.dev>
In-Reply-To: <15708@nixpkgs.nixlore.dev>
References: <15708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15708#issuecomment-221698230
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo should this have been updated as well with your patch, to be 11.3? https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/facetimehd-firmware/default.nix 

Building firmware locally, I get:

```
➜  nixpkgs git:(facetimehd-16.03) nix-build . -A facetimehd-firmware
these derivations will be built:
  /nix/store/mdlqq1jcyvx1rs94sl02wmfc0lx5w8d1-unpack.drv
  /nix/store/q5lxl6rps4q81kziw35598bdmwpnipjq-osxupd10.11.2.dmg.drv
  /nix/store/pkxv1kxm13inp3c5l2kfh6ylx1n5w0xm-facetimehd-firmware-1.43.drv
building path(s) ‘/nix/store/agjhdvghy8hdzmmifcikl6m5vh739bss-unpack’
building path(s) ‘/nix/store/abavaywkf6p9x057b67pyjlk98ak5lpg-osxupd10.11.2.dmg’

trying https://support.apple.com/downloads/DL1849/en_US/osxupd10.11.2.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   462  100   462    0     0    263      0  0:00:01  0:00:01 --:--:--  4442
100 1782k  100 1782k    0     0   737k      0  0:00:02  0:00:02 --:--:-- 5498k
building path(s) ‘/nix/store/aynpy27rwp8wfaj3qmjq1zkxs6na8yda-facetimehd-firmware-1.43’
building
cpio: warning: skipped 2601658 bytes of junk
xzcat: /nix/store/abavaywkf6p9x057b67pyjlk98ak5lpg-osxupd10.11.2.dmg: Unexpected end of input
cpio: premature end of file
/nix/store/aynpy27rwp8wfaj3qmjq1zkxs6na8yda-facetimehd-firmware-1.43
```
