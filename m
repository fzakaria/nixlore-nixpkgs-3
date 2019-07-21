From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to iterate on failed Haskell builds
Date: Sun, 21 Jul 2019 03:22:07 +0000
Message-ID: <65210.c513515941@nixpkgs.nixlore.dev>
In-Reply-To: <65210@nixpkgs.nixlore.dev>
References: <65210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65210#issuecomment-513515941
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the case that one doesn't follow the above advice to use `genericBuild` and uses `eval` directly, quoting (`eval "$thephase"` instead of `eval $thephase`) is important because the phase script usually contains newlines, and it'll be a syntax error otherwise.

Also, if for some reason `zsh` is used in the nix shell environment, `setopt shwordsplit` should be used because [zsh by default does not expand](http://zsh.sourceforge.net/FAQ/zshfaq03.html) `$stuffWithMultipleWords` to multiple words, but puts implicit quotes around it (which surprises many phase scripts).
