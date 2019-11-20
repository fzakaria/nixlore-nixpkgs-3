From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libgda on darwin due to itstool error
Date: Wed, 20 Nov 2019 11:00:10 +0000
Message-ID: <73762.c555953205@nixpkgs.nixlore.dev>
In-Reply-To: <73762@nixpkgs.nixlore.dev>
References: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762#issuecomment-555953205
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird, because it seems to work fine for me on zsh:
```
$ sw_vers
ProductName:	Mac OS X
ProductVersion:	10.15.1
BuildVersion:	19B88

$ $(echo $SHELL) --version
zsh 5.6.2 (x86_64-apple-darwin18.0.0)

$ ls -la $(realpath $(which itstool))
-r-xr-xr-x  1 seb  admin  68734 Jan  1  1970 /nix/store/rr6hg4mq1q2banx6b24ij1bskpm4sphw-itstool-2.0.6/bin/itstool

$ head -n1 $(which itstool)
#!/nix/store/721drf5czkl3pr0d5993fxl3dsaivdca-python3-3.7.5-env/bin/python -s

$ cat /nix/store/721drf5czkl3pr0d5993fxl3dsaivdca-python3-3.7.5-env/bin/python
#! /nix/store/4l15aq4m0hzkhn23qhgg7sbj750cb4wr-bash-4.4-p23/bin/bash -e
export NIX_PYTHONEXECUTABLE='/nix/store/721drf5czkl3pr0d5993fxl3dsaivdca-python3-3.7.5-env/bin/python3.7'
export NIX_PYTHONPATH='/nix/store/721drf5czkl3pr0d5993fxl3dsaivdca-python3-3.7.5-env/lib/python3.7/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/9a5bl4gvzdm69fvhwbwln5ld6vn55iyx-python3-3.7.5/bin/python"  "$@"

$ itstool
msgid ""
msgstr ""
"Project-Id-Version: PACKAGE VERSION\n"
"POT-Creation-Date: 2019-11-20 11:58+0100\n"
"PO-Revision-Date: YEAR-MO-DA HO:MI+ZONE\n"
"Last-Translator: FULL NAME <EMAIL@ADDRESS>\n"
"Language-Team: LANGUAGE <LL@li.org>\n"
"MIME-Version: 1.0\n"
"Content-Type: text/plain; charset=UTF-8\n"
"Content-Transfer-Encoding: 8bit\n"
```
It seems to be a limitation introduced by bash:
```
$ bash -c itstool
from: can't read /var/mail/__future__
from: can't read /var/mail/__future__
^C^C^C^C^C^C^C^C^C
```
