From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: hide warnings when setting PATH
Date: Sat, 08 Jul 2017 05:24:44 +0000
Message-ID: <27227.c313834974@nixpkgs.nixlore.dev>
In-Reply-To: <27227@nixpkgs.nixlore.dev>
References: <27227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27227#issuecomment-313834974
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a meta comment about this PR, which is that there is no design. There is just code. The code should be the implementation of some design. What I have written down is a high level design. In a PR where the first solution wasn't accepted, you should get the hint to level up your game.

That is, I would expect my high level design to be refined to a specific implementation design (e.g. that you want to implement it using code written in `fish`) and then that's something I could look at and judge in mere seconds.

Look in the mess in which you are now. You only spent time implementing a wrong solution twice during which you wasted the time of every reviewer involved as well as your own.

Please close this PR, open a new one taking into account that 
* it has to work
* it needs to respect the semantics of fish (i.e. do not destroy the spirit of the fish warning feature
* it should not be terribly slow
* someone reading the code shouldn't be required to be a fish expert to know what's going on (e.g. I had to google some syntax, which would have been unnecessary if this had been written with the intention of being readable)
