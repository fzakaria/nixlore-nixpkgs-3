From: "iamlyth" <iamlyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BD+ decoding library does not work
Date: Wed, 18 Feb 2026 06:34:21 +0000
Message-ID: <75646.c3919003702@nixpkgs.nixlore.dev>
In-Reply-To: <75646@nixpkgs.nixlore.dev>
References: <75646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-3919003702
X-GitHub-Login: iamlyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In addition to AACS and BD+ you might need some databases. One can find these on the Internet. Here is an example script: https://github.com/puppylinux-woof-CE/woof-CE/blob/849a9faa7ea8cac74e04d04e4f99f4425652c26b/woof-code/rootfs-skeleton/usr/local/bin/bdplayback_aacs
> 
> Right so I just figured out what my problem was thanks to looking at the script. It turns out that the capitalization of the keydb matters (makes sense due to case sensitive file names on Linux).
> 
> The file has to be called `~/.config/aacs/KEYDB.cfg` or else it will not work (I was previously trying with `~/.config/aacs/KEYDB.cfg`.

I'm still having an issue with this. Getting aacs.c:121: No usable AACS libraries found.
Fixing the capitalization on the KEYDB.cfg file didn't do it for me. I'm on the unstable branch if that helps track this issue. I see there was [a recent pull request](https://github.com/NixOS/nixpkgs/pull/477154) that was brought in to address this and was wondering if this makes this resolution outdated

My current config looks like this
```
let
		libbluray = pkgs.libbluray.override {
			withAACS = true;
			withBDplus = true;
			withJava = true;
		};
		vlc = pkgs.vlc.override { inherit libbluray; };
	in
       environment.systemPackages = with pkgs; [vlc]
```
