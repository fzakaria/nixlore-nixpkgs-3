From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Sun, 08 Apr 2018 22:03:56 +0000
Message-ID: <37857.c379586502@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-379586502
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr Thank you! Scanning fixed!..  Short version: user must be in "scanner" group.

Long version:
I went this way: https://wiki.archlinux.org/index.php/SANE/Scanner-specific_problems#HP
```
$ hp-makeuri 192.168.2.20
...
CUPS URI: hp:/net/Officejet_Pro_8600?ip=192.168.2.20
SANE URI: hpaio:/net/Officejet_Pro_8600?ip=192.168.2.20
HP Fax URI: hpfax:/net/Officejet_Pro_8600?ip=192.168.2.20
```
Tried to feed:
`$ scanimage --device "hpaio:/net/Officejet_Pro_8600?ip=192.168.2.20" -L`
with no results, but then decided to try:
`$ sudo scanimage --device "hpaio:/net/Officejet_Pro_8600?ip=192.168.2.20" -L`

et voila!..

Thus, listed groups (cat /etc/group | sort | less -X) , found `scanner` group (which wasn't there), `# usermod myusername -aG scanner` , re-loginned, scanimage could detect it as user!

I will edit the header of bug, that HP Toolbox does not work (hp-toolbox). Its great tool, but I can live without it now that I can use the device via 3rd party software. :)
