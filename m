From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Tue, 14 Jul 2015 11:31:07 +0000
Message-ID: <7835.c121209528@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-121209528
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please explain why we need `importArgs`? It strikes me as a really ugly hack that I'd hate to see in a stable release (because then we'll be stuck with it forever).

Indeed, `importArgs` is a hack to work-around the fact that we are unable to know if an argument is used to compute the closure, or if it used to compute the content of the modules.  Basically, it serves the same purpose as the `specialArgs` added in #8204, without making a special attribute for it.

I think we should look for a before-closure module logic in a proper way, and I agree that this is an hack for the moment.  I will close this pull request and open a new one for adding error context on the argument evaluation.
