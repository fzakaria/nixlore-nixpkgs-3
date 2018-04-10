From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 16:56:06 +0000
Message-ID: <38639.c380172996@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380172996
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh... but previously, if you were on Darwin and encountered some package that claims to be unsupported on Darwin, and if you had a theory that this was only due to the package (or its dependencies) having too strict platforms bounds (i.e. in practice, `meta.platforms = linux;`), you could test this theory with absolutely no code changes at all, just by doing `NIXPKGS_ALLOW_BROKEN=1 nix-build '<nixpkgs>' -A foo`, (i.e. adding a single environment variable or the equivalent `--arg config` incantation)  and seeing how far you get. This exact workflow has been suggested on IRC several times.

After these changes, that workflow is no longer possible without those side-effects that I mentioned. Now you need to clone nixpkgs, start making those `s/platforms.linux/platforms.unix/` edits before you even know if the end result is going to work or not. If it didn't all the effort of manually editing those files went to waste. To me this is a step backwards.
