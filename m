From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Tue, 05 Jan 2021 08:31:40 +0000
Message-ID: <21796.c754488689@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-754488689
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now.

Unfortunately, upstream hardcodes hundreds of absolute paths such as /usr/share and /usr/lib and /usr/include.

Even now we replace a lot of them:

https://github.com/NixOS/nixpkgs/blob/f6e519f39e4d6ee694c2a3d5de8f3f263c57980b/pkgs/misc/drivers/hplip/default.nix#L97-L112

But I guess that's not enough. I think we should have a more versatile test / fix for this issue, and ideally talk about this with upstream.. It's also hard to distinguish when inspecting the tarball, which absolute paths are not used eventually and which are left in $out after install, since the build supports some configure flags which we do use:

https://github.com/NixOS/nixpkgs/blob/f6e519f39e4d6ee694c2a3d5de8f3f263c57980b/pkgs/misc/drivers/hplip/default.nix#L114-L126
