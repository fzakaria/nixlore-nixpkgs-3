From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to add extra entries to systemd-boot
Date: Fri, 15 Sep 2017 12:57:27 +0000
Message-ID: <21534.c329775267@nixpkgs.nixlore.dev>
In-Reply-To: <21534@nixpkgs.nixlore.dev>
References: <21534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21534#issuecomment-329775267
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, didn't realise systemd-boot was not in debian. It used to have gummiboot (which is what systemd-boot was called before it moved into systemd) but apparently doesn't support systemd-boot yet. I'd say your best bet is to chainload debian's grub in that case — add something like `/boot/loader/entries/debian.conf`, with contents like
```
title Debian
efi /efi/debian/grubx64.efi
```
