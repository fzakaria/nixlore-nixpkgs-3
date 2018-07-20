From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Fri, 20 Jul 2018 13:57:04 +0000
Message-ID: <43849.c406608267@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-406608267
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this important / how does this issue affect us?

Because in [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix/blob/09d0eaa605111ea516dfaa0e7341a71ff1a63042/survey/default.nix) I override Cabal to add a new flag `--enable-executable-static` so that Haskell executables can be built statically (see also [this overview](https://github.com/NixOS/nixpkgs/issues/43795) on the effort.

I do this on all Haskell executables.

For many of them, it complains:

```
unrecognized 'configure' option `--enable-executable-static'
```

because even though I have explicitly told nix to use my version of Cabal, GHC eventually does not link that version in.
