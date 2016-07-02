From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sat, 02 Jul 2016 23:34:44 +0000
Message-ID: <15995.c230127213@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-230127213
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stack works just fine on NixOS with or without the --nix flag. If you don't use that feature, then you'll simply have to install the necessary system dependencies manually.

Thanks ! That's good to know because it didn't seem to work that way. Now that I know how it is supposed to work I am ready to try it harder ;-)

> Huh? Nixpkgs master has all LTS versions up to and including version 6.5.

You're right. Sorry for all the side notes. But for what it's worth, I keep getting this error in emacs:

```
Suspicious state from syntax checker haskell-stack-ghc: Checker haskell-stack-ghc returned non-zero exit code 1, but no errors from output: error: attribute ‘lts-6_5’ missing, at (string):1:536
```

But yeah `stack build` does work correctly with `lts-6.5`. I still have to figure out what's going on exactly with the checker and how I can fix it (I do enable `nix` in ~/.stack/config.yaml)

PS:
- I am trying to keep my base `nixos` with the stable channel while I am using `stack` from `nixpkgs master` in user space (setting  nixpkgs master to be found on NIX_PATH).
- I am actually trying to get `intero` up and running within emacs on nixos.
