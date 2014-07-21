From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Mon, 21 Jul 2014 22:44:30 +0000
Message-ID: <3101.c49676389@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-49676389
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now feature complete. I've confirmed the following:
- [x] The installer script works
- [x] Launching XQuartz.app directly works
- [x] Starting Xquartz via launching an X app works
- [x] Xft fonts work
- [x] Font caching works
- [x] glxgears works
- [x] Fonts look goddamn gorgeous

I'm now using this `xquartz` package instead of the [macosforge installer](xquartz.macosforge.org), and it works great.

@jwiegley @viric @vcunat (and any other interested parties):

Can I have you take a look at this? If I did everything correctly, it shouldn't impact Linux/NixOS (maybe some rebuilds due to extra empty environment variables on those platforms, but nothing more).
