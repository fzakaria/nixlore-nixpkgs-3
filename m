From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exec -a broken on coreutils
Date: Sun, 04 Sep 2016 16:53:57 +0000
Message-ID: <17267.c244614283@nixpkgs.nixlore.dev>
In-Reply-To: <17267@nixpkgs.nixlore.dev>
References: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267#issuecomment-244614283
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The thing is, since no other distro does this (the single-binary feature was added specifically for the stripped-down android userland), all the miscellaneous software that does have a dependency is going to stay broken forever (for example - who can you picture ever fixing https://git.zx2c4.com/password-store/tree/src/password-store.sh#n140 ?). Having a smaller coreutils isn't part of NixOS's core value proposition, so I don't think it makes sense to innovate there if the cost is that more random things are broken that "just work" on other distros. A certain amount of breakage is unavoidable just due to how Nix works - why opt in to more pain when we do have a choice?

Also, changing coreutils is a mass-rebuild type of change - modifying it via packageOverrides doesn't strike me as a reasonable workaround (I just tried it - but all I want is for passmenu to work, not to rebuild docker and chromium from source).
