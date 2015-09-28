From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell fails at startup
Date: Mon, 28 Sep 2015 09:54:24 +0000
Message-ID: <10074.c143697263@nixpkgs.nixlore.dev>
In-Reply-To: <10074@nixpkgs.nixlore.dev>
References: <10074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10074#issuecomment-143697263
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `jupyter_core` to the propagatedBuildInputs:
```
Sep 28 11:52:30 katara bash[28716]: ihaskell:
Sep 28 11:52:30 katara bash[28716]: Ran commands:
Sep 28 11:52:30 katara bash[28716]: which jupyter
Sep 28 11:52:30 katara bash[28716]: which jupyter
Sep 28 11:52:30 katara bash[28716]: /nix/store/9g90rw5kmnmjq1lglpb1ix60njm22hba-ipython-faux-environment/bin/jupyter --version
Sep 28 11:52:30 katara bash[28716]: which /nix/store/9g90rw5kmnmjq1lglpb1ix60njm22hba-ipython-faux-environment/bin/jupyter
Sep 28 11:52:30 katara bash[28716]: withTmpDir
Sep 28 11:52:30 katara bash[28716]: rm -f /tmp/tmpThreadId41804289383846930886
Sep 28 11:52:30 katara bash[28716]: mkdir /tmp/tmpThreadId41804289383846930886
Sep 28 11:52:30 katara bash[28716]: mkdir -p /tmp/tmpThreadId41804289383846930886/haskell
Sep 28 11:52:30 katara bash[28716]: writefile /tmp/tmpThreadId41804289383846930886/haskell/kernel.json
Sep 28 11:52:30 katara bash[28716]: cp /nix/store/sjay5j8f3iiblkwlszknzr3y7iidh69r-ihaskell-0.8.0.0/share/x86_64-linux-ghc-7.10.2/ihaskell-0.8.0.0/html/kernel.js /tmp/tmpThreadId41804289383846930886/haskell/kernel.js
Sep 28 11:52:30 katara bash[28716]: cp /nix/store/sjay5j8f3iiblkwlszknzr3y7iidh69r-ihaskell-0.8.0.0/share/x86_64-linux-ghc-7.10.2/ihaskell-0.8.0.0/html/logo-64x64.png /tmp/tmpThreadId41804289383846930886/haskell/logo-64x64.png
Sep 28 11:52:30 katara bash[28716]: which ipython
Sep 28 11:52:30 katara bash[28716]: rm -rf /tmp/tmpThreadId41804289383846930886
Sep 28 11:52:30 katara bash[28716]: Exception: user error (Pattern match failure in do expression at src/IHaskell/IPython.hs:204:5-16)
Sep 28 11:52:30 katara systemd[1]: ihaskell.service: main process exited, code=exited, status=1/FAILURE
Sep 28 11:52:30 katara systemd[1]: Unit ihaskell.service entered failed state.
Sep 28 11:52:30 katara systemd[1]: ihaskell.service failed.
```
It’s also pretty verbose, can we stop it from dumping everything it does into the journal?

This is the failing pattern match:
``` haskell
Just ipython <- SH.which "ipython"
```
It seems like that “shell script” needs to be patched.
