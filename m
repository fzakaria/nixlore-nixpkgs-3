From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quartus requires i686-linux to build on x86_64-linux
Date: Mon, 04 May 2020 22:44:52 +0000
Message-ID: <86506.c623746883@nixpkgs.nixlore.dev>
In-Reply-To: <86506@nixpkgs.nixlore.dev>
References: <86506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86506#issuecomment-623746883
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I see what's happening. When Nix was complaining about i686-linux missing I had this in my nix.conf:
```
extra-platforms = aarch64-linux
```
If I remove `extra-platforms` entirely, I'm able to build i686 freetype. My guess is that Nix is treating the fact that x86_64-linux entails the ability to build for i686-linux by setting `extra-platforms = i686-linux` by default on that platform. By defining `extra-platforms = aarch64-linux` in my nix.conf, I'm overriding that default (rather than adding more platforms), so I can't build freetype.

Closing this, since it seems this is a Nix configuration quirk rather than a problem with the Quartus packages (thanks for adding those by the way!).
