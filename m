From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Sun, 06 Aug 2017 13:07:20 +0000
Message-ID: <27159.c320505916@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#issuecomment-320505916
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roblabla We have a general policy to only cherry-pick changes from master. We could also update Gitlab to 9.4 on master, mark it as broken instead of completely removing it and cherry-pick it to 17.03. We have to make sure it really works on 17.03 though. :)

I'm not sure how many people are actually using Gitlab on NixOS because we still have some open issues like #19828 I sadly can't reproduce on my running Gitlab instances.

Alternatively, we could also try to use the Debian Package and not package the Ruby dependencies with `bundlerEnv` and `bundix` ourselves to get Gitlab working on master and 17.09. I'm not sure if I will have time to do that before 17.09.

If you or somebody else would like to give it a shot, please go ahead. I would very much appreciate that. :+1:
