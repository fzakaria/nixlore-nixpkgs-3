From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Fri, 12 Jun 2020 10:06:38 +0000
Message-ID: <65231.c643190717@nixpkgs.nixlore.dev>
In-Reply-To: <65231@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#issuecomment-643190717
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what you are doing is just fine, the problem must be `build-vm-with-bootloader` is ignoring failures in the install script. I tested with nixos-install and it does work:

```
installing the boot loader...
setting up /etc...
updating GRUB 2 menu...
Can't read file 'doesnotexist.pwd'! at /nix/store/qps12bpls270qk8pb298abjzsjvnb00w-install-grub.pl line 264.
```

It would be good to have a NixOS installer test for grub with passwords but I get the OCR to work in the grub screen. I'll try some more before giving up.
Otherwise I'll go on and merge this as is.
