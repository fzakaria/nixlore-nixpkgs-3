From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Fetch sources
Date: Fri, 09 Feb 2018 23:44:43 +0000
Message-ID: <34755.c364601407@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755#issuecomment-364601407
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `fetchSources` name is misleading. None of the examples seem to fetch _sources_ but instead fetch something binary.
May I suggest `fetchBinaries` or, even better, `selectArch` instead?
`selectArch` also suggests more generic usage anywhere where nixpkgs dispatches on `stdenv.system`.

The `.sources` thing is nice and also integrates well with a little related experiment we run at SLNOS, which looks like this:

```nix
src = selectSource {
  tarball = fetchurl {};
  vcs = fetchgit {};
}
```

(You can then specify which source `selectSource` would give by default with `nixpkgs.config`.)

The point of the experiment is to make it possible to (eventually) review _all_ changes to _all_ packages.

(We have a little system where we vote for and/or veto git commits to nixpkgs, this would (eventually) extend it to voting for all changes to the whole system.)
