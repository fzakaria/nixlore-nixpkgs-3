From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad service: add .config option
Date: Sun, 24 Feb 2019 12:16:37 +0000
Message-ID: <51206.c466768780@nixpkgs.nixlore.dev>
In-Reply-To: <51206@nixpkgs.nixlore.dev>
References: <51206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51206#issuecomment-466768780
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the nixos test, I noticed these messages on restart:

```
machine: waiting for success: xmonad --restart
machine: running command: xmonad --restart
machine: exit status 0
machine: must succeed: sleep 3
machine# [   32.612863] xsession[846]: XMonad is recompiling and replacing itself another XMonad process because the current process is called "xmonad" but the compiled configuration should be called "xmonad-x86_64-linux"
machine# [   32.618327] xsession[846]: XMonad will use ghc to recompile, because "/home/alice/.xmonad/build" does not exist.
machine# [   32.620922] xsession[846]: XMonad skipping recompile because it is not forced (e.g. via --recompile), and neither xmonad.hs nor any *.hs / *.lhs / *.hsc files in lib/ have been changed.
machine# [   32.624601] xsession[846]: /home/alice/.xmonad/xmonad-x86_64-linux: executeFile: does not exist (No such file or directory)
machine: exit status 0
```

Does the attempt to recompile make sense here?
