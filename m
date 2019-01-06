From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Sun, 06 Jan 2019 20:03:38 +0000
Message-ID: <51344.c451770215@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-451770215
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats apparently because `%pylab` does some magic. With plain `python` or `ipython` no graphical plot is shown:
```
$ nix-shell -p "(python3.withPackages(ps: with ps; [ ipython matplotlib tkinter]))"

[nix-shell:~]$ ipython3
Python 3.7.2 (default, Dec 24 2018, 03:41:55) 
Type 'copyright', 'credits' or 'license' for more information
IPython 7.1.1 -- An enhanced Interactive Python. Type '?' for help.

In [1]: from matplotlib.pyplot import plot

In [2]: plot(range(10), range(10))
Out[2]: [<matplotlib.lines.Line2D at 0x7f054b7d4940>]

In [3]:
```
But when tkinter was present at compile time of matplotlib, that does work.
