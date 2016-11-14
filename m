From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user not removed + home directory not created + NixOS confused
Date: Mon, 14 Nov 2016 22:13:37 +0000
Message-ID: <20406.c260480469@nixpkgs.nixlore.dev>
In-Reply-To: <20406@nixpkgs.nixlore.dev>
References: <20406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20406#issuecomment-260480469
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was investigating why `/etc/passwd` (and `/etc/group`) weren't usable (or to be precisely, writable). Running `mount` gives me (apart from a too huge list ... 2 pages is far too much for this setup):

```
/dev/mmcblk0p1 on /etc/passwd type ext4 (ro,relatime,data=ordered)
/dev/mmcblk0p1 on /etc/group type ext4 (ro,relatime,data=ordered)
```

`/dev/mmcblk0p1` is the SD card from which I'm running the backup (NixOS) system. This looks **very** wrong to me.
