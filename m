From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Sat, 02 Apr 2016 08:29:24 +0000
Message-ID: <14379.c204672042@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379#issuecomment-204672042
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, now I get it. The problem is not that the libraries are not linked; the problem is that we have them listed in `-L`, but _not_ in `-rpath`. So the linker sees no problem -- it finds libraries where pointed, but the resulting library fails to find what's needed.

I think this can only be detected by `ldd` (but I'm not sure). Maybe we also can change `-rpath`-adding algorithm to take them from `-L`s if a path in `-L` is in the Nix store...
