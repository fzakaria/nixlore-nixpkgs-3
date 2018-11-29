From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg packages don't cross compile
Date: Thu, 29 Nov 2018 04:41:36 +0000
Message-ID: <51178.c442704342@nixpkgs.nixlore.dev>
In-Reply-To: <51178@nixpkgs.nixlore.dev>
References: <51178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51178#issuecomment-442704342
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it worked for me with:
```
nix-build --arg crossSystem '(import ./. {}).lib.systems.examples.armv7l-hf-multiplatform' -A xorg.libX11
```

But the error is the same mentioned in https://github.com/NixOS/nixpkgs/pull/51180#discussion_r237349993, which is a deeper issue.
