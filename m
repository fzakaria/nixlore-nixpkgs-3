From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dejavu-fonts: 2.35 -> 2.37, simplify build process
Date: Mon, 29 Aug 2016 19:46:13 +0000
Message-ID: <17523.c243233499@nixpkgs.nixlore.dev>
In-Reply-To: <17523@nixpkgs.nixlore.dev>
References: <17523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17523#issuecomment-243233499
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone have an idea why we build the font instead of using binary `*.ttf` from upstream directly?

Open source, they said. I saw a nice source package and built it — fonts
contain enough magic to be considered software and be philosophically 
worth a source build when it's reasonably cheap.

Let's just say I thought in terms of adding a «Bunch of Unicode fonts»
(actual commit message), not the default system font with closure 
considerations for the minimal graphical install.

> Doing that by default would help me to break a cycle when solving https://github.com/NixOS/nixpkgs/issues/17571.

Well, if there is a good reason to use prebuilt upstream package, then
it's an understandable change.

Never thought I would participate in a discussion of fonts from 
_bootstrapping_ point of view, to be honest… (not a complaint, just an
observation)
