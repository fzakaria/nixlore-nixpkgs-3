From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, treewide: Add missing MIPS arches, and fix existing usage
Date: Fri, 23 Feb 2018 21:44:20 +0000
Message-ID: <35247.c368147196@nixpkgs.nixlore.dev>
In-Reply-To: <35247@nixpkgs.nixlore.dev>
References: <35247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35247#issuecomment-368147196
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to google, the Fuloong MiniPC is based on a Loongson 2F, which wikipedia says is a MIPS64.  That doesn't stop it from running 32 bit code (MIPS64 specifies a backward compatibility mode) and it does look rather like whoever set it up for nixpkgs is expecting to do just that. https://en.wikipedia.org/wiki/Loongson#Loongson_2F

For [nixwrt](https://github.com/telent/nixwrt) so far I've been defining the systems inline where I needed it - e.g. https://github.com/telent/nixwrt/blob/nixwrt/nixwrt/default.nix#L18 but maybe that's a completely back to front way of doing it. I am happy to add an example system and platform for "generic mips-based router" to this PR if you think that makes it more generally useful to other people?
