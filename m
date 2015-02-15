From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 12:31:02 +0000
Message-ID: <6342.c74415555@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74415555
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more findings:

Homepage is http://microscheme.org/, not the gihub page.

How useable is microscheme without avr-gcc and avrdude? I guess at least avr-gcc is a needed at all times, right? If so, microscheme should be wrapped to include avr-gcc in PATH. (grep for wrapProgram in nixpkgs to see examples).

Bonus: send small patch to upstream microscheme developer(s) to improve the "make install" target:
- don't use sudo (they even say in the README to install with "sudo make install", so there is definitely no need for sudo _inside_ the makefile)
- don't hardcode install to /usr/local/bin; install to PREFIX instead (which can _default_ to /usr/local/bin)
- install examples (right now one has to clone the repo anyway to fully test microscheme, so the nix package isn't a "complete" solution yet)
