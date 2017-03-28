From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Tue, 28 Mar 2017 23:25:47 +0000
Message-ID: <24386.c289935501@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-289935501
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I do this, with an encrypted `/boot` on the same partition as `/`, is as follows:
```
  boot.initrd.luks.devices = [{
    name = "cryptlvm"; device = "/dev/disk/by-uuid/<redacted>";
    allowDiscards = true;
    keyFile = "/crypto_keyfile.bin";
  }];
  boot.initrd.prepend = ["${/crypto_keyfile.cpio.gz}"];
```
Works fine on nixos unstable without the errors you're mentioning. You could set up secondary encrypted filesystems with `crypttab` if you wanted to.

iirc `crypto_keyfile.cpio.gz` is created with
```
cpio -o -H newc <<< "crypto_keyfile.bin" > crypto_keyfile.cpio
gzip crypto_keyfile.cpio
```
