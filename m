From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptop: init at 0.1.0
Date: Sun, 30 Jul 2017 19:38:56 +0000
Message-ID: <27778.c318924308@nixpkgs.nixlore.dev>
In-Reply-To: <27778@nixpkgs.nixlore.dev>
References: <27778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27778#issuecomment-318924308
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Fridh!  I saw that comment In the python contributing guide, but wasn't sure where to put it instead of `python-packages.nix`.

I'm also struggling a little to test this.  The nox command seems to be dying after trying to build some unrelated Haskell packages in my personal `config.nix` (that build on their own), and I can't seem to figure out how to get this thing to build in nix-repl.  Somehow I did get it to build and put it in my path, and it works for Python 2.7, but I suspect it's busted for Python 3.  Is there some set of commands I should be running along the lines of:
```
nix-shell '<src>' -p "python27Packages.crypto"
```
