From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Thu, 14 Jun 2018 15:14:38 +0000
Message-ID: <41034.c397332127@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-397332127
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see. In the first run just after `rm -r ~/.dropbox-dist`, dropbox downloads version 40.4.46, uses python2, does not stop with the`libgcc_s.so.1` error, and gets stuck with #35303.

Then I try
```sh
$ cd
$ rm -r .dropbox-dist                                                     
$ wget -O - "https://www.dropbox.com/download?plat=lnx.x86_64" | tar xzf -  # downloads 51.4.66
$ nix-shell -p dropbox --run dropbox
```
Version 51.4.66 seems to use both python2 and 3, and stops with the `libgcc_s.so.1` error. Sorry for confusing you!

Note that both versions of python are contained in the downloaded dropbox distribution:
```
$ ls .dropbox-dist/dropbox-lnx.x86_64-51.4.66/python*
.dropbox-dist/dropbox-lnx.x86_64-51.4.66/python-packages-27.zip
.dropbox-dist/dropbox-lnx.x86_64-51.4.66/python-packages-35.zip
```
So I think dropbox uses them.
