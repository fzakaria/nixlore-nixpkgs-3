From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Thu, 27 Nov 2014 10:28:18 +0000
Message-ID: <5140.c64772219@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140#issuecomment-64772219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303: the freetype subpixel hinting remains the same (i.e. the `INFINALITY_FT_*` vars), only it got updated (bohoomil's version against freetype 2.5.*).

Infinality is just pseudonym of a person, so it obscures things a bit (especially when that person is not maintaining the patches anymore). I believe a significant part of font config changes (i.e. what this issue is about) are mostly independent of the subpixel hinting and probably a matter of personal taste, too. Some parts were overriding hinting style (and other properties) of some particular fonts, which was surely done w.r.t. to infinality rendering, but I don't think there will be a dramatically observable difference if those font config changes are missing.

However, it might be nice to have a customizable nixos option that sets the vars and uses the bohoomil's updated font config changes (by linking the files into `/etc/fonts/conf.d/`). I can try creating it, but there are many things I want to finish before the release, so feel free to try yourselves.
