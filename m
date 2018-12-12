From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Wed, 12 Dec 2018 09:32:25 +0000
Message-ID: <51872.c446521630@nixpkgs.nixlore.dev>
In-Reply-To: <51872@nixpkgs.nixlore.dev>
References: <51872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51872#issuecomment-446521630
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Debug_Symbols](https://nixos.wiki/wiki/Debug_Symbols) article has educated me some.

I've tried to read the derivation for the QtScript on my system, but it's missing:
```
$ realpath "$(type -P "kmail")"
/nix/store/37angcmf0npkfxa3m7rr988na52pcln1-kmail-18.08.0/bin/kmail
$ ldd /nix/store/37angcmf0npkfxa3m7rr988na52pcln1-kmail-18.08.0/bin/kmail | grep qtscript
        libQt5Script.so.5 => /nix/store/vk1ifz8540zrzchs93y6z07wfxmwh62k-qtscript-5.11.1/lib/libQt5Script.so.5 (0x00007f41e994f000)
$ nix-store --query --deriver /nix/store/vk1ifz8540zrzchs93y6z07wfxmwh62k-qtscript-5.11.1/
/nix/store/92jkrjd1hx2df3l4c2mvdwgirj95cn8v-qtscript-5.11.1.drv
$ ls /nix/store/92jkrjd1hx2df3l4c2mvdwgirj95cn8v-qtscript-5.11.1.drv
ls: cannot access '/nix/store/92jkrjd1hx2df3l4c2mvdwgirj95cn8v-qtscript-5.11.1.drv': No such file or directory
```
