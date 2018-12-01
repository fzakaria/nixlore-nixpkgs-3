From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: misc fixes
Date: Sat, 01 Dec 2018 21:04:23 +0000
Message-ID: <51337.c443458428@nixpkgs.nixlore.dev>
In-Reply-To: <51337@nixpkgs.nixlore.dev>
References: <51337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51337#issuecomment-443458428
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does fix the mathjax issue. I also added a commit to fix a jmol issue I noticed while playing with it (its a shame we can't properly automatically test the interactive things).

The empty display is because we actually build `matplotlib` without any graphical backend by default. Sage comes with `tkinter`, so you can explicitly set the backend with `plt.switch_backend("tkagg")`. We should probably change that.

In the jupyter notebook or the CLI you can select a backend using `%matplotlib tk` or `%matplotlib inline`.
