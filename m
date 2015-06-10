From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap partition should be encrypted
Date: Wed, 10 Jun 2015 19:55:41 +0000
Message-ID: <8277.c110892288@nixpkgs.nixlore.dev>
In-Reply-To: <8277@nixpkgs.nixlore.dev>
References: <8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8277#issuecomment-110892288
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian's [decrypt_derived](http://anonscm.debian.org/viewvc/pkg-cryptsetup/cryptsetup/trunk/debian/README.initramfs?view=markup) script may be useful for this (in `/lib/cryptsetup/scripts/decrypt_derived`). This way you don't need to enter multiple passwords during boot and it works without LVM (for the case if the root partition is already encrypted)

[Here is the documentation](http://anonscm.debian.org/viewvc/pkg-cryptsetup/cryptsetup/trunk/debian/README.initramfs?view=markup)
