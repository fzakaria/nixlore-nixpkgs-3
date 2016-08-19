From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infinality: update fontconfig-ultimate, add cairo patches
Date: Fri, 19 Aug 2016 20:52:08 +0000
Message-ID: <17846.c241132002@nixpkgs.nixlore.dev>
In-Reply-To: <17846@nixpkgs.nixlore.dev>
References: <17846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17846#issuecomment-241132002
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an issue with applying the very large Infinality patches from fontconfig-ultimate to FreeType (not the cairo ones) even when fonts.fontconfig.ultimate.enable is set to false. The three options I think we should have are:
- Unmodified (vanilla) FreeType (currently possible if `useEncumberedCode` is false, though other software than FreeType gets Infinality patches)
- FreeType with subpixel rendering enabled (currently not possible without having all the fontconfig-ultimate patches)
- fontconfig-ultimate, with patches applied to FreeType and other software (currently the default, also implies subpixel rendering)

Unfortunately, fontconfig-ultimate hasn't been actively maintained lately and is likely to have some trouble with the 2.7 release of FreeType, which adds a new bytecode hinting mode. (Which was added in 2.6.4 and enabled by default, but that was reverted in 2.6.5.)
