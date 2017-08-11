From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Fri, 11 Aug 2017 10:23:29 +0000
Message-ID: <24386.c321778078@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-321778078
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked at crypttab, and it appears that using crypttab is no different from just using NixOS's `boot.initrd.luks.devices` specification. Both achieve the same thing. What neither achieves is the usage of a password-protected `/crypto_keyfile.bin`. It is trivial to use one that is not password protected, as that is just the a property of `keyFile`.

I think that we need a new NixOS luks option, that allows a designation of a primary keyfile device, whether that is `/crypto_keyfile.bin` or my own `/luks-key.img`, which then gets mapped to a name, and where that name can be used as the `keyFile` setting for all other subsequent luks devices. This would achieve a password protected keyfile, that doesn't involve any extra tooling like gnupg, but only using existing luks tools.

Previously I was relying an insertion ordered luks opening operations, but with the new alphabetical ordering, a designated keyfile option should be used instead.

This option could automate a declarative single password unlock for LUKS systems, as upon nixos-rebuild, it could generate the cpio archive, attach it to initrd, and then make it the first LUKS device to be opened. Then it is up to the user to specify the `/dev/mapper/...` as the keyfile for luks devices they want opened automatically.
