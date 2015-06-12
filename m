From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird fontforge dependency in NixOS headless image
Date: Fri, 12 Jun 2015 07:37:51 +0000
Message-ID: <8301.c111394545@nixpkgs.nixlore.dev>
In-Reply-To: <8301@nixpkgs.nixlore.dev>
References: <8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8301#issuecomment-111394545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO anything font-related will be useless on a typical headless server-like config. I'd take the default from what's in `services.xserver.enable` &ndash; that's possible and sensible, isn't it?

@copumpkin: you're mistaken, as `dejavu_fonts` retains no references at all, so you shouldn't get fontforge in the image. But there would be fontconfig, I think.
