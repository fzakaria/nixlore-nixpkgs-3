From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Fri, 14 Oct 2016 10:23:31 +0000
Message-ID: <19508.c253763808@nixpkgs.nixlore.dev>
In-Reply-To: <19508@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#issuecomment-253763808
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for the time being, what would you recommend for packaging home assistant?

The way I see it, we can do one of the following:

1) Package the bare minimum (ie the server without any modules and its requirements). Then let it download via PIP as it launches.

2) Item 1 + how ever many additional modules I can be bothered to manually write expressions for.

3) Use pypi2nix on the `requirements_all.txt` file and use it as an external source.

4) Wait for a more elegant solution.

2 seems a bit pointless as there will be modules that require PIP anyway and there is not much difference between having 70% and 97% of the packages dynamically installed.

3 requires additional work on the part of the person using home assistant which doesn't seem like a nice solution.

That really only leaves us with option 1.
