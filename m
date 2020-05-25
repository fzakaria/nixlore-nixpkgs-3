From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch systemd-nspawn to check /etc/localtime against /etc/zoneinfo instead of /usr/share/zoneinfo
Date: Mon, 25 May 2020 08:55:34 +0000
Message-ID: <88852.c633461501@nixpkgs.nixlore.dev>
In-Reply-To: <88852@nixpkgs.nixlore.dev>
References: <88852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88852#issuecomment-633461501
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give us some more detail about your system, and the container you're trying to run?

We do patch some paths in `src/nspawn/nspawn.c` (and we could probably patch more), but I was able to do the following:

```
mkdir -p tmp
cd tmp
wget https://nspawn.org/storage/archlinux/archlinux/tar/image.tar.xz
sudo tar xvJf image.tar.xz
rm image.tar.xz
sudo systemd-nspawn -D . -M foo
```

without getting the error message.
