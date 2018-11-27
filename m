From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Tue, 27 Nov 2018 23:05:44 +0000
Message-ID: <50900.c442252715@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-442252715
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for the detailed explanation!

Just to set this straight: there are a lot of (hard to package) implementations that can be used, to make the package actually usable you have to specify an environment variable which points to the actual library right? (sorry if I missed something, I never used this ecosystem before ^^)

If that's the case, I still have some concerns about encouraging users to use a different package not built with Nix (I'm referring to `libdrmaa` and `HTCondor` here) for the full setup. If you want to use the binding in a python-based environment managed by Nix you may want to place this in an overlay (IIRC we don't have hard rules for rejecting packages though).

It's certainly possible that we simply have different opinions if the above is the case, then I'd rather ask in the IRC what experienced maintainers think about this (I'm rather new here as maintainer, so I don't want to reject packages when the author has an understandable position I simply disagree with).

> It is a common pattern in nixpkgs to have software rely on environment variables to operate. For example, the setupHook in python will set PYTHONPATH accordingly so that python packages can work. User still can override that variable and impurely use different modules if they want, we don't treat this case as impurity. What you propose looks more like python.withPackages to me. That is another idiom that we also use in nixpkgs. It is also not my favourite.

Agreed, I'm doing this myself in certain cases :)

But here you have a setup which is pure by default (explicitly defined Python packages living inside store paths). If a user modifies this (and maybe disables sandboxing) it's obviously possible to pull in additional (implicit) dependencies, but that's IMHO not what Nix was made for :)
