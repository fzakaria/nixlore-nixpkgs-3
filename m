From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Thu, 22 Nov 2018 23:37:42 +0000
Message-ID: <50925.c441134027@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-441134027
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tries to locate python3 via pkg-config. Below is the config.log.
```
647 configure:6455: checking for a Python interpreter with version >= 3.4
 648 configure:6472: python -c import sys # split strings by '.' and convert to numeric. Append some zeros # because we need at least 4 digits for \
     the hex conversion. # map returns an iterator in Python 3.0 and a list in 2.x minver = list(map(int, '3.4'.split('.'))) + [0, 0, 0] minverhex \
     = 0 # xrange is not present in Python 3.0 and range returns an iterator for i in list(range(0, 4)): minverhex = (minverhex << 8) + minver[i] s\
     ys.exit(sys.hexversion < minverhex)
 649 configure:6475: $? = 0
 650 configure:6481: result: python
 651 configure:6489: checking for python
 652 configure:6507: found /nix/store/1sf1lkplgwrp0c3b7m8329gcrbw1isk0-python3-3.7.1/bin/python
 653 configure:6519: result: /nix/store/1sf1lkplgwrp0c3b7m8329gcrbw1isk0-python3-3.7.1/bin/python
 654 configure:6537: checking for python version
 655 configure:6544: result: 3.7
 656 configure:6556: checking for python platform
 657 configure:6563: result: linux
 658 configure:6589: checking for python script directory
 659 configure:6624: result: ${prefix}/lib/python3.7/site-packages
 660 configure:6633: checking for python extension module directory
 661 configure:6668: result: ${exec_prefix}/lib/python3.7/site-packages
 662 configure:6683: checking for python-3.7
 663 configure:6690: $PKG_CONFIG --exists --print-errors "python-${PYTHON_VERSION}"
 664 Package python-3.7 was not found in the pkg-config search path.
 665 Perhaps you should add the directory containing `python-3.7.pc'
 666 to the PKG_CONFIG_PATH environment variable
 667 No package 'python-3.7' found
 668 configure:6693: $? = 1
 669 configure:6707: $PKG_CONFIG --exists --print-errors "python-${PYTHON_VERSION}"
 670 Package python-3.7 was not found in the pkg-config search path.
 671 Perhaps you should add the directory containing `python-3.7.pc'
 672 to the PKG_CONFIG_PATH environment variable
 673 No package 'python-3.7' found
 674 configure:6710: $? = 1
 675 configure:6724: result: no
 676 No package 'python-3.7' found
 677 configure:6740: error: Package requirements (python-3.7) were not met:
 678 
 679 No package 'python-3.7' found
```
Apparently, there is no such pc:
```
 [nix-shell:~/pi/btrfs-progs-v4.19]$ pkg-config --list-all|grep python
  
```
