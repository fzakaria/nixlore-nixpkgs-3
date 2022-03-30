From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Wed, 30 Mar 2022 15:48:42 +0000
Message-ID: <54707.c1083313568@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1083313568
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround for being unable to change `$TMPDIR` for a running nix-daemon (i.e. you use NixOS), I wrote a little script for myself which increases `/tmp` size by adding swap (on a btrfs rootfs):

```shell
readonly SWAPFILE="/swap/swapfile"

[ ! -d /swap ] && sudo btrfs subvolume create /swap

if [ -f "$SWAPFILE" ]; then
   echo "error, $SWAPFILE already exists"
   exit 2
fi

sudo touch "$SWAPFILE"
sudo chmod 600 "$SWAPFILE"
sudo chattr -c "$SWAPFILE"
sudo chattr +C "$SWAPFILE"
sudo fallocate -l 32G "$SWAPFILE"
sudo mkswap "$SWAPFILE"
sudo swapon "$SWAPFILE"
sudo mount -oremount,size=32G /tmp
```

It was really useful when building linux kernel several times (while 16 GiB RAM for `/tmp` is not enough for storing its temporary build products).
