From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 10:48:07 +0000
Message-ID: <23050.c281634471@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281634471
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer To this point I thought only zfs refuses to mount a partition onto a non-empty directory.
You can do the following (while your actual boot partition is not mounted).

```
$ mv /boot/ /boot-backup
$ mkdir /boot
$ mount /dev/sda1 /boot
$ sudo nixos-rebuild switch
```

and then remove `nofail` because otherwise you have to always manually mount  boot, or you will have a problem with updates getting lost after reboot.
