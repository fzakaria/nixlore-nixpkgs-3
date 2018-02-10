From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Sat, 10 Feb 2018 08:58:31 +0000
Message-ID: <34796.c364637266@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-364637266
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm definitely not a lawyer either. I don't know what the wording of `PLEASE READ THE FOLLOWING` means legally.

However, I'm used to Arch Linux, where there is an easy-to-use package called [`virtualbox-ext-oracle`](https://aur.archlinux.org/packages/virtualbox-ext-oracle/) that will automatically download and install the Oracle Extension Pack.[^1]

It seems unfortunate that a great, hands-off distro like NixOS would require a manual step like it currently does.

> IANAL, but one solution that might be possible is a configuration flag for accepting the license which has a description that includes this line.

This would work for me. :+1:

Although in the case of the `virtualbox` package, it seems like it should be enough for the user to specify the `nixpkgs.config.virtualbox.enableExtensionPack` flag.  The description for the `enableExtensionPack` flag should have a link to the Oracle PUEL.

[^1] However, this is a user-provided package, not officially supported by Arch Linux.
