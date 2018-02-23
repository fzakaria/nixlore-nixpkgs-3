From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Fri, 23 Feb 2018 21:20:29 +0000
Message-ID: <35374.c368141741@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374#issuecomment-368141741
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> System-wide `LD_LIBRARY_PATH` turned out to be a fragile approach, IMHO, and we'd like to get rid of it for OpenGL.

And replace it with what? Whatever you replace it with, this can use the same mechanism.

I think most of `config.pulseaudio` patches from this branch should be squashed and merged into master with some cleanups (will do later).

As to the general idea, it works well, but the whole thing together doesn't work as well as I want because many apps start using `apulse` instead of pure ALSA, which is tolerable, but is not what I want. I'm working on a better thing ATM.
