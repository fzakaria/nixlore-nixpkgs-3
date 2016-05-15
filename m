From: "nickjanus" <nickjanus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Sun, 15 May 2016 00:05:50 +0000
Message-ID: <14680.c219258455@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-219258455
X-GitHub-Login: nickjanus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to note that the above did not work for me in an arch install.  I've since found a thumb drive, so I'll copy the iso over and install that way.
```
[root@hydra mnt]# chroot . nix/store/*-nixos-system-*/init

<<< NixOS Stage 2 >>>

mount: / not mounted or bad option

       In some cases useful info is found in syslog - try
       dmesg | tail or so.
rm: cannot remove '/var/setuid-wrappers': Device or resource busy
running activation script...
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LANG = "en_US.utf8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LANG = "en_US.utf8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
starting systemd...
Trying to run as user instance, but the system has not been booted with systemd.
```
Looking through dmesg, it seems as if the setup of /etc is what failed
```
#### Activation script snippet etc:
# Set up the statically computed bits of /etc.
echo "setting up /etc..."
/nix/store/48zgyzbngzsl2nysql1jpfghkfbzgx4q-perl-5.22.1/bin/perl -I/nix/store/xmpplvvfj1xddsiclbbvw4aw4hxz073c-perl-File-Slurp-9999.19/lib/perl5/site_perl /nix/store/1hzvalfcpsryma
```
dmesg:
```
[ 1042.611566] booting system configuration /nix/store/sxi78zg2vb0ip6h96frcb0bbymk5mfw2-nixos-system-nixos-16.03.769.f98d57b
[ 1042.648038] stage-2-init: running activation script...
[ 1042.652991] stage-2-init: setting up /etc...
[ 1042.654452] stage-2-init: perl: warning: Setting locale failed.
[ 1042.654535] stage-2-init: perl: warning: Please check that your locale settings:
[ 1042.654582] stage-2-init: LANGUAGE = (unset),
[ 1042.654624] stage-2-init: LC_ALL = (unset),
[ 1042.654664] stage-2-init: LANG = "en_US.utf8"
[ 1042.654715] stage-2-init: are supported and installed on your system.
[ 1042.654769] stage-2-init: perl: warning: Falling back to the standard locale ("C").
[ 1042.720300] stage-2-init: perl: warning: Setting locale failed.
[ 1042.720363] stage-2-init: perl: warning: Please check that your locale settings:
[ 1042.720402] stage-2-init: LANGUAGE = (unset),
[ 1042.720438] stage-2-init: LC_ALL = (unset),
[ 1042.720472] stage-2-init: LANG = "en_US.utf8"
[ 1042.720515] stage-2-init: are supported and installed on your system.
[ 1042.720561] stage-2-init: perl: warning: Falling back to the standard locale ("C").
```
