From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Thu, 19 Nov 2015 13:16:16 +0000
Message-ID: <11018.c158054054@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-158054054
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, thank You again, but it seems that that does not save the day either. :-/ 

Quite a mystery. Should it be of any help, I mention that I'm using the older Raspberry Pi that has 512MiB RAM and a single core. The /nix is actually a 16GiB USB stick, mounted to the /nix, and to save the flash card from tear and wear, the /tmp is a RAM-fs and the swap aprtition is switched off, again, to save the flash card from wearing. The /tmp is a 50MiB, RAM based, partition.

```
pi@raspberrypi / $ nix-channel --add https://nixos.org/channels/nixpkgs-unstable
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LC_CTYPE = "en_US.UTF-8",
    LANG = "en_GB.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
pi@raspberrypi / $ nice -n10 nix-env -iA nixpkgs.hello
error: attribute ‘nixpkgs’ in selection path ‘nixpkgs.hello’ not found
pi@raspberrypi / $ df
Filesystem     1K-blocks    Used Available Use% Mounted on
/dev/root        7572648 7060780    107440  99% /
devtmpfs          218252       0    218252   0% /dev
tmpfs             222520       0    222520   0% /dev/shm
tmpfs             222520    8712    213808   4% /run
tmpfs               5120       4      5116   1% /run/lock
tmpfs             222520       0    222520   0% /sys/fs/cgroup
tmpfs              51200       8     51192   1% /tmp
/dev/mmcblk0p1     57288   20232     37056  36% /boot
tmpfs              44508       0     44508   0% /run/user/1000
/dev/sda1       15256976  160332  14298592   2% /nix
pi@raspberrypi / $ 
```

Oh, and the /nix is recursively owned by the user "pi".

```
pi@raspberrypi / $ nix-channel --update
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LC_CTYPE = "en_US.UTF-8",
    LANG = "en_GB.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_GB.UTF-8").
downloading Nix expressions from ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.03pre71923.3087ef3//nixexprs.tar.xz’...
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
100 6095k  100 6095k    0     0   918k      0  0:00:06  0:00:06 --:--:--  986k
unpacking channels...
pi@raspberrypi / $ nice -n10 nix-env -iA nixpkgs.hello
error: ‘/nix/var/nix/profiles/per-user/pi’ is not a symlink
pi@raspberrypi / $ 
```

Interestingly on AMD64 the 

```
/nix/var/nix/profiles/per-user/pi
```

analogue is not a symlink either, but on AMD64 there are no such problems, no such error messages.
