From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Sat, 30 Dec 2017 23:47:57 +0000
Message-ID: <33146.c354575461@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-354575461
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: Sorry to piggyback on this, but I have the same problem with Krita, where I can't run it on Travis CI (required for build to convert .kra files to .png) without setting `QT_QPA_PLATFORM_PLUGIN_PATH` in a wrapper: https://github.com/yegortimoshenko/zhenya-slim-theme/blob/8c3f85a394024398767ad1d09fff29ae21084d05/default.nix

I would really like to drop it from the build system and move it into Nixpkgs. It can be reproduced on any Linux machine that has Nix installed: `nix-shell -p krita --pure --run krita`. I get:

```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
```

What is the current way around this? Setting it in `shellHook`? Can it be fixed for all Qt apps?
