From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-scipy doesn't register properly in python's searchpatch
Date: Sun, 25 Oct 2015 08:05:06 +0000
Message-ID: <528.c150899607@nixpkgs.nixlore.dev>
In-Reply-To: <528@nixpkgs.nixlore.dev>
References: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528#issuecomment-150899607
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter this problem today as a new user and I am very confused how nix handles python package.

I did `nix-env -i python2.7-numpy`.  After that, `import numpy` in python 2.7 returns `No module named numpy`. Is this a bug? Or I am expected to do something more complex in order to make my numpy work such as creating an environment for all the python packages?  But that is not what I want.  I hope numpy is accessible in my user environment, not a special development environment.

Of course I can set `PYTHONPATH=~/.nix-profile/lib/python2.7/site-packages` as a workaround, but I think that will confuse python3.
