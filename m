From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Thu, 21 Feb 2019 06:45:10 +0000
Message-ID: <51344.c465881825@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-465881825
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thats apparently because `%pylab` does some magic. With plain `python` or `ipython` no graphical plot is shown:

Turns out it actually enabled the `WxAgg` backend.

> But when tkinter was present at compile time of matplotlib, that does work.

Indeed, so it seems this backend (just as Cocoa) [actually need to be build](https://github.com/matplotlib/matplotlib/pull/13075).

Go for it, but include this observation that these two backends, contrary to the others, require building.
