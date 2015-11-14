From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation of "hello" fails on Raspberry Pi
Date: Sat, 14 Nov 2015 11:39:16 +0000
Message-ID: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After freshly compiling Nix on Raspberry Pi ([Raspbian](https://www.raspbian.org/) OS) the "hello" fails to install. The key phrase here is:

```
error: substituter ‘download-from-binary-cache.pl’ died unexpectedly
```

The details:

```
pi@raspberrypi ~ $ which nix-
nix-build             nix-daemon            nix-install-package   nix-pull              
nix-channel           nix-env               nix-instantiate       nix-push              
nix-collect-garbage   nix-generate-patches  nix-log2xml           nix-shell             
nix-copy-closure      nix-hash              nix-prefetch-url      nix-store             
pi@raspberrypi ~ $ nix-channel --add http://nixos.org/channels/nixpkgs-unstable
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LC_CTYPE = "en_US.UTF-8",
    LANG = "en_GB.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
pi@raspberrypi ~ $ ls /nix/
var
pi@raspberrypi ~ $ ls /nix/var/
nix
pi@raspberrypi ~ $ ls /nix/var/nix/
profiles
pi@raspberrypi ~ $ ls /nix/var/nix/profiles/
per-user
pi@raspberrypi ~ $ ls /nix/var/nix/profiles/per-user/
pi
pi@raspberrypi ~ $ ls /nix/var/nix/profiles/per-user/pi/
pi@raspberrypi ~ $ nix-channel --update
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LC_CTYPE = "en_US.UTF-8",
    LANG = "en_GB.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
downloading Nix expressions from ‘http://nixos.org/releases/nixpkgs/nixpkgs-16.03pre71923.3087ef3//nixexprs.tar.xz’...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LC_CTYPE = "en_US.UTF-8",
    LANG = "en_GB.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6095k  100 6095k    0     0   897k      0  0:00:06  0:00:06 --:--:--  940k
unpacking channels...
download-using-manifests.pl: perl: warning: Setting locale failed.
download-using-manifests.pl: perl: warning: Please check that your locale settings:
download-using-manifests.pl:    LANGUAGE = (unset),
download-using-manifests.pl:    LC_ALL = (unset),
download-using-manifests.pl:    LC_CTYPE = "en_US.UTF-8",
download-using-manifests.pl:    LANG = "en_GB.UTF-8"
download-using-manifests.pl:     are supported and installed on your system.
download-using-manifests.pl: perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
download-from-binary-cache.pl: perl: warning: Setting locale failed.
download-from-binary-cache.pl: perl: warning: Please check that your locale settings:
download-from-binary-cache.pl:  LANGUAGE = (unset),
download-from-binary-cache.pl:  LC_ALL = (unset),
download-from-binary-cache.pl:  LC_CTYPE = "en_US.UTF-8",
download-from-binary-cache.pl:  LANG = "en_GB.UTF-8"
download-from-binary-cache.pl:     are supported and installed on your system.
download-from-binary-cache.pl: perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
created 2 symlinks in user environment
pi@raspberrypi ~ $ nice -n10 nix-env -i hello
installing ‘hello-2.10’
download-using-manifests.pl: perl: warning: Setting locale failed.
download-using-manifests.pl: perl: warning: Please check that your locale settings:
download-using-manifests.pl:    LANGUAGE = (unset),
download-using-manifests.pl:    LC_ALL = (unset),
download-using-manifests.pl:    LC_CTYPE = "en_US.UTF-8",
download-using-manifests.pl:    LANG = "en_GB.UTF-8"
download-using-manifests.pl:     are supported and installed on your system.
download-using-manifests.pl: perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
download-from-binary-cache.pl: perl: warning: Setting locale failed.
download-from-binary-cache.pl: perl: warning: Please check that your locale settings:
download-from-binary-cache.pl:  LANGUAGE = (unset),
download-from-binary-cache.pl:  LC_ALL = (unset),
download-from-binary-cache.pl:  LC_CTYPE = "en_US.UTF-8",
download-from-binary-cache.pl:  LANG = "en_GB.UTF-8"
download-from-binary-cache.pl:     are supported and installed on your system.
download-from-binary-cache.pl: perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/36ifik4hak3p8j7r1q5w1r13fnwazyjf.narinfo’ after 5 seconds...
error: substituter ‘download-from-binary-cache.pl’ died unexpectedly
pi@raspberrypi ~ $ nice -n10 nix-env -i hello
installing ‘hello-2.10’
download-using-manifests.pl: perl: warning: Setting locale failed.
download-using-manifests.pl: perl: warning: Please check that your locale settings:
download-using-manifests.pl:    LANGUAGE = (unset),
download-using-manifests.pl:    LC_ALL = (unset),
download-using-manifests.pl:    LC_CTYPE = "en_US.UTF-8",
download-using-manifests.pl:    LANG = "en_GB.UTF-8"
download-using-manifests.pl:     are supported and installed on your system.
download-using-manifests.pl: perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
download-from-binary-cache.pl: perl: warning: Setting locale failed.
download-from-binary-cache.pl: perl: warning: Please check that your locale settings:
download-from-binary-cache.pl:  LANGUAGE = (unset),
download-from-binary-cache.pl:  LC_ALL = (unset),
download-from-binary-cache.pl:  LC_CTYPE = "en_US.UTF-8",
download-from-binary-cache.pl:  LANG = "en_GB.UTF-8"
download-from-binary-cache.pl:     are supported and installed on your system.
download-from-binary-cache.pl: perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
error: substituter ‘download-from-binary-cache.pl’ died unexpectedly
pi@raspberrypi ~ $ uname -a
Linux raspberrypi 4.1.7+ #817 PREEMPT Sat Sep 19 15:25:36 BST 2015 armv6l GNU/Linux
pi@raspberrypi ~ $ date
Sat Nov 14 11:29:42 UTC 2015
pi@raspberrypi ~ $ nix-env -v
error: no operation specified
Try ‘nix-env --help’ for more information.
pi@raspberrypi ~ $ nix-env --version
nix-env (Nix) 1.10
pi@raspberrypi ~ $ echo $CFLAGS 
-mtune=native -ftree-vectorize
pi@raspberrypi ~ $ echo $PATH
/home/pi/inst/nix/bin:/home/pi/.nix-profile/bin:/opt/mmmv/ruby/v_x_x_x_in_use/bin::/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/local/games:/usr/games
pi@raspberrypi ~ $ df
Filesystem     1K-blocks    Used Available Use% Mounted on
/dev/root        7572648 7011884    156336  98% /
devtmpfs          218252       0    218252   0% /dev
tmpfs             222520       0    222520   0% /dev/shm
tmpfs             222520    4616    217904   3% /run
tmpfs               5120       4      5116   1% /run/lock
tmpfs             222520       0    222520   0% /sys/fs/cgroup
tmpfs              51200       8     51192   1% /tmp
/dev/mmcblk0p1     57288   20232     37056  36% /boot
tmpfs              44508       0     44508   0% /run/user/1000
/dev/sdb1       15256976  163652  14295272   2% /nix
pi@raspberrypi ~ $ which nix-env
/home/pi/inst/nix/bin/nix-env
pi@raspberrypi ~ $ whoami
pi
pi@raspberrypi ~ $
```

The environment, before compilation of the Nix, can be replicated by using 
[this 8GiB flash card image](http://technology.softf1.com/mmmv_raspbian_t1/2015/bittorrent_seeds/2015_11_14_8GiB_flashcard_image_of_mmmv_raspbian_t1.img.bz2). An external storage device has to be mounted to /nix and the original source resides at 

```
/home/pi/mmmv_raspbian_t1/src
```

The lines to use in Nix src folder: 

```
 rm -fr /home/pi/inst/nix/*
./configure --prefix=/home/pi/inst/nix
```

The 

```
/nix
```

was owned by user "pi" and had permissions 0755

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11018
