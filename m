From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Thu, 03 Jan 2019 08:08:18 +0000
Message-ID: <51344.c451076625@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-451076625
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely get a Tk window when I add `tkinter` to an environment:
```
$ nix-shell -p "(python3.withPackages(ps: with ps; [ ipython matplotlib tkinter]))" -I nixpkgs=. 
these derivations will be built:
  /nix/store/0qinnl18hln46d5f2m4g256f5ayx7p4y-python3-3.7.2-env.drv
building '/nix/store/0qinnl18hln46d5f2m4g256f5ayx7p4y-python3-3.7.2-env.drv'...
created 390 symlinks in user environment

[nix-shell:~/Code/libraries/nixpkgs]$ ipython
Python 3.7.2 (default, Dec 24 2018, 03:41:55) 
Type 'copyright', 'credits' or 'license' for more information
IPython 7.1.1 -- An enhanced Interactive Python. Type '?' for help.

In [1]: %pylab                                                                                                                                                                                                                                     
Using matplotlib backend: TkAgg
Populating the interactive namespace from numpy and matplotlib

In [2]: plot(range(10), range(10))                                                                                                                                                                                                                 
Out[2]: [<matplotlib.lines.Line2D at 0x7fb3c579c780>]

In [3]: 
```
I didn't get it directly to work with `notebook`, but if there's an issue there, it's unrelated to the matplotlib build.
