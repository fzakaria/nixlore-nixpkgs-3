From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: 1.8.2 -> 2018-04-10
Date: Thu, 23 Aug 2018 10:31:15 +0000
Message-ID: <45276.c415369218@nixpkgs.nixlore.dev>
In-Reply-To: <45276@nixpkgs.nixlore.dev>
References: <45276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45276#issuecomment-415369218
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Ninja's release hasn't been bumped for a long time (September 2017), and the git version contains many fixes that aren't in any release, including https://github.com/mesonbuild/meson/issues/3992 which was an issue at my workplace.  The official stance (see comments on that issue) seems to be that distributions should just package the git.

I'm happy to just bump `default.nix` to the git version if you'd prefer, I just thought it would be safer to keep the release packaged in case the git one broke something.  I see similar patterns for several other packages, e.g. `arb`/`arb-git` (though I note that `arb-git` is actually older than `arb`, so maybe not a great example…).
