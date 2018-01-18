From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Thu, 18 Jan 2018 12:42:15 +0000
Message-ID: <24386.c358635274@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-358635274
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel Since you're using tank.keyFile as your keyFile, and I'm assuming the combination of crypttab and systemd-cryptsetup-generator will unlock multiple drives. Where do you store the tank.keyFile in the extra initrd?

```
  boot.initrd.prepend = ["${/crypto_keyfile.cpio.gz}"];
```

What is inside your `.cpio.gz` in order to get a `/mnt-root/root/tank.keyfile` working?

BTW I want to move to native zfs encryption anyway.
