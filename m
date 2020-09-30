From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 30 Sep 2020 21:28:11 +0000
Message-ID: <43795.c701656296@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-701656296
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do people distribute binaries of Haskell app for macOS normally?

@srid I'm not very expert on OSX, but the same Apple page says

> Rather, we strive to ensure binary compatibility in each dynamically linked system library and framework.

so I suspect people will link the Haskell libs in statically, but the OSX system libraries/frameworks dynamically.

The page further goes on with

> If your project absolutely must create a statically linked binary, you can get the `Csu` (C startup) module from [Darwin](http://www.opensource.apple.com/) and try building `crt0.o` for yourself. Obviously, we won't support such an endeavor.

but I have no clue whether that works in practice.
