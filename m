From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Mon, 18 May 2015 18:23:43 +0000
Message-ID: <7859.c103159789@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-103159789
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, post-boot decryption of volumes doesn't work either. I get this when calling `cryptsetup` manually or when using `udisksctl`:

```
Error unlocking /dev/sd[XY]: Command-line `cryptsetup luksOpen "/dev/sd[XY]" "luks-super-long-uuid" ' exited with non-zero exit status 1: Cannot initialize device-mapper. Is dm_mod kernel module loaded?
```

And yes, `dm_mod` is loaded.
