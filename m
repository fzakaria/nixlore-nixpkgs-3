From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5Full broken on master and release-16.09
Date: Tue, 06 Sep 2016 20:40:48 +0000
Message-ID: <18367.c245083755@nixpkgs.nixlore.dev>
In-Reply-To: <18367@nixpkgs.nixlore.dev>
References: <18367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18367#issuecomment-245083755
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember the old structure (and is cumbersome to reproduce -- how far back do I have to go to get something to build?). At least 'qmake' is in the bin/ directory with your fix. And more importantly, I was able build an example qt app inside `nix-shell -p qtcreator gcc qt5Full gnumake`. So yes, I think this is a good fix.

I'm running nox-review with this patch to check if there are any breakage (I'm paranoid when it comes to regressions), but I guess it cannot break more than the current state ;-) So please push it if you like.
