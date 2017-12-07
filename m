From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox-esr: 52.5.0esr -> 52.5.1esr"
Date: Thu, 07 Dec 2017 22:54:40 +0000
Message-ID: <32418.c350119714@nixpkgs.nixlore.dev>
In-Reply-To: <32418@nixpkgs.nixlore.dev>
References: <32418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32418#issuecomment-350119714
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Firefox derivation tends to break every second update.
>
> What do you mean? Does ot apply to `firefox-esr`?

I build all of the available firefoxes on configurations with very
different package overrides regularly (sometimes with a delay of a
couple of days to a couple of weeks) and since I don't trust the hydra
cache I see all the problems that transpire while compiling those. And,
yes, they do break a lot, and I have to do reverts like this one a lot
locally. ESR is not as crazy as mainline, but still, it breaks
frequently enough to be an annoyance.

This PR is a kind of voicing of my concern for this problem. Surely I'm
not the only one who has to regularly revert firefox updates, but other
people are simply silent.

I think firefox should get at least two versions of each derivation (as
tor-browser derivation does) unless its a security update for the
branch. Even in the latter case, I would mark the old one as
`meta.insecure`, not simply remove it.

If we agree to this policy, I can write that up as a comment to
`packages.nix` for future updates and push that into this PR.
