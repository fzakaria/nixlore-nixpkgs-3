From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Fri, 09 Aug 2019 23:47:38 +0000
Message-ID: <66406.c520097221@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-520097221
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure it's possible that way.
Do you need to be able to suspend-to-disk?
Otherwise you can use `swapDevices.*.randomEncryption.enable = true`

If you do, you cannot use `randomEncryption`. See the [ArchWiki](https://wiki.archlinux.org/index.php/Dm-crypt/Swap_encryption)
Two of the three approaches they suggest unlock the rootfs and swap using the same key (they are part of the same LUKS volume). But you want to have them separate and even have the key for the swap on the rootfs - I think that'd prevent you from suspending-to-disk, too.
But even if it didn't want to read it from there, we'd have to make sure to get order right and unlock the swap first.

Summary:
What do you want?
Is our `swapDevices.*.encrypted` useful/working as it is?
