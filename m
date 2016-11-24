From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R has a large number of superfluous dependencies.
Date: Thu, 24 Nov 2016 21:01:23 +0000
Message-ID: <20695.c262844156@nixpkgs.nixlore.dev>
In-Reply-To: <20695@nixpkgs.nixlore.dev>
References: <20695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20695#issuecomment-262844156
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is generally expected, that all those packages are needed for producing a proper R, then they would be enabled by default.

I can't say what constitutes a "proper R," but I can say that I would expect to be able to easily use R without X11.

> Even so, we might want to use multiple outputs, putting those files that are needed for, say, X11, in a separate output.

I'm not sure that multiple outputs would be sufficient, since the interpreter needs to link (or not link) against several different libraries for X11 support. Are you suggesting that there be multiple outputs, each with its own R interpreter with different integrations linked in?
