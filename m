From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Mon, 03 Feb 2020 20:52:02 +0000
Message-ID: <37857.c581612539@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-581612539
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hp-setup` doesn't even work for me. It's a similar python-dbus error. It first prints `warning: python-dbus not installed`, and then a traceback on line `import dbus`: `ImportError: No module named dbus`. I'm on 19.03, nixos-unstable, and hplip version 3.19.6.
> 
> I get the same output as yours from hp-doctor dependencies except python-dbus is not found. I'm guessing your output was from before problem 2 was fixed.

Same here. Did you manage to fix it in the meantime?

I already ran `hp-makeuri` and `scanimage --device ...`, but without success:

```bash
$ hp-makeuri 172.16.3.1
warning: python-dbus not installed.

HP Linux Imaging and Printing System (ver. 3.19.6)
Device URI Creation Utility ver. 5.0

...

CUPS URI: hp:/net/Officejet_Pro_8600?ip=172.16.3.1
SANE URI: hpaio:/net/Officejet_Pro_8600?ip=172.16.3.1
HP Fax URI: hpfax:/net/Officejet_Pro_8600?ip=172.16.3.1

Done.

$ scanimage --device "hpaio:/net/Officejet_Pro_8600?ip=172.16.3.1" -L
device `v4l:/dev/video0' is a Noname FaceTime HD Camera (Built-in):  virtual device
$ sudo scanimage --device "hpaio:/net/Officejet_Pro_8600?ip=172.16.3.1" -L
device `v4l:/dev/video0' is a Noname FaceTime HD Camera (Built-in):  virtual device
```
