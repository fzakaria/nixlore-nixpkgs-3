From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Thu, 11 Aug 2016 15:05:49 +0000
Message-ID: <17631.c239189633@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-239189633
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra doesn't `nixos-rebuild` handle Nix upgrade automatically so user shouldn't never get this error?

I think it's common for folks not to upgrade Nix (non-nixos) and we have to have a way for them to do so when nixpkgs requirement is bumped.

Maybe Nix should have some autoupgrading logic in there? Or at least warn that newer version is around.

For example pip (python installer) checks for newer versions on invocations and caches that for a while:

```
You are using pip version 8.0.2, however version 8.1.2 is available.
You should consider upgrading via the 'pip install --upgrade pip' command.
```

I think this PR is "good enough" until we find a better way.

It's very important for Nix installation/usage not to introduce blockers since that gives people a sense of unstable package manager, leaving them in the paradox.
