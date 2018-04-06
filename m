From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE: "lock screen before sleep" not working
Date: Fri, 06 Apr 2018 10:28:11 +0000
Message-ID: <38492.c379214082@nixpkgs.nixlore.dev>
In-Reply-To: <38492@nixpkgs.nixlore.dev>
References: <38492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38492#issuecomment-379214082
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setting uses `xflock4`.

```
[davidak@X230:~]$ xflock4 
Property "/general/LockCommand" does not exist on channel "xfce4-session".
```

The problem is described here: https://unix.stackexchange.com/questions/101806/why-doesnt-my-screen-lock-in-xfce

You get to this page: https://wiki.archlinux.org/index.php/Xfce#Lock_the_screen

>xflock4 is the reference Bash script which is used to lock an Xfce session . It tries consecutively four screen lockers or exits with return code 1 if it fails to find any. Therefore, for xflock4 to succeed, either xscreensaver, gnome-screensaver, slock or xlockmore needs to be installed.

>In particular the light-locker session locker integrates well with xfce4-power-manager:

```
[davidak@X230:~]$ light-locker-command -l
The program ‘light-locker-command’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.lightlocker
```

I think the best method to solve this is to install this package when enabling xfce.
