From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox-cli: minor refactoring to play nice with dropbox
Date: Fri, 15 Apr 2016 10:06:10 +0000
Message-ID: <14077.c210399053@nixpkgs.nixlore.dev>
In-Reply-To: <14077@nixpkgs.nixlore.dev>
References: <14077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14077#issuecomment-210399053
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg `dropbox-cli` on its own is not a thing in nixos, since it has a reference to `dropbox`. I wonder if anybody is actually launching dropbox from script, by calling the binary. My guess is, that most people launching dropbox in a non standard way would do so by `dropbox start` from `dropbox-cli`.

I have had installed `dropbox` along side of `dropbox-cli` and noticed the collision, but no build error. So one should take precedence. I forget which one. We should make sure that having both installed, `dropbox-cli` takes precedence.
