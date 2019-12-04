From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build timestamp leaks into ISO installation images
Date: Wed, 04 Dec 2019 17:37:54 +0000
Message-ID: <74944.c561758486@nixpkgs.nixlore.dev>
In-Reply-To: <74944@nixpkgs.nixlore.dev>
References: <74944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74944#issuecomment-561758486
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-as mkisofs --modification-date=1997010100000000` did not work.
```patch
- --sort-weight 0 /
+ --sort-weight 0 / --
+ -alter_date b =$SOURCE_DATE_EPOCH /EFI/boot /boot/grub --
+ -as mkisofs
```
did work, but would fail for images that do not have `/EFI/boot` or `/boot/grub` - so it would be good to fix this 'more generally' (or alternatively keep track of which to-be-timestamped files are in there, but that is inelegant and brittle)
