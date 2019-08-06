From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 06 Aug 2019 13:29:19 +0000
Message-ID: <65724.c518669684@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518669684
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about the matter @worldofpeace?

I think wrapped and unwrapped packages are confusing to users because they the paradigm isn't documented. However I'm not sure I can follow here what the issue was?

> "What make target to use in each phase?", perhaps we should never the less override the phases?

The `buildPhase` does the [`all`](https://gitlab.com/sequoia-pgp/sequoia/blob/master/Makefile#L44) goal first, and `checkPhase` [here](https://gitlab.com/sequoia-pgp/sequoia/blob/master/Makefile#L54), and then lastly  [`installPhase`](https://gitlab.com/sequoia-pgp/sequoia/blob/master/Makefile#L85).
I think `all` should switch `build` with `build-release`, it'd be an interesting MR. 
In any case, if that's the issue, you'd only need to override the `buildPhase` to do what we expect the first goal to do anyway.
