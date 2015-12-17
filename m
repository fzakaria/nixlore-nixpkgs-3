From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: cleanup, use archive as a source
Date: Thu, 17 Dec 2015 11:20:24 +0000
Message-ID: <11675.c165427785@nixpkgs.nixlore.dev>
In-Reply-To: <11675@nixpkgs.nixlore.dev>
References: <11675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11675#issuecomment-165427785
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pushed commit makes flash fail to build on `i686-linux`. The problem is that the `flash-plugin*.tar.gz` glob doesn't work there, as shown by the following log with added `ls -l` commands.

```
building path(s) ‘/nix/store/fs4gpgdrvfz94ic92zafxxzmyryqi9kp-flashplayer-11.2.202.554’
unpacking sources
unpacking source archive /nix/store/ynn9xn3sa4zhak3yp9vrsrpwz41g129y-fp_11.2.202.554_archive.zip
source root is .
total 12
-rw-r--r-- 1 nixbld nixbld 4896 Dec 17 11:11 env-vars
drwxr-xr-x 5 nixbld nixbld 4096 Dec 17 11:11 fp_11.2.202.554_archive
total 12656
-rw-rw-rw- 1 nixbld nixbld 6963199 Dec  1 08:05 flashplayer_11_2r202_554_linux.i386.tar.gz
-rw-rw-rw- 1 nixbld nixbld 5992629 Dec  1 08:05 flashplayer_11_2r202_554_linux_sa.i386.tar.gz
tar: option requires an argument -- 'f'
Try 'tar --help' or 'tar --usage' for more information.
```
