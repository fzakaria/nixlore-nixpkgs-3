From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Tue, 12 Dec 2017 10:44:21 +0000
Message-ID: <32405.c351014212@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-351014212
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is here is that there is no way that I know of to self-reference a module option without triggering infinite recursion. If you know, do tell me!

It doesn't seem possible without changing either they way Nix works or the sources in nixpkgs.
@Infinisil noted that the `apply` argument of `mkOption` can be used to implement this filter but still one need to change the expression in nixpkgs.

> Another use case: services.xserver.desktopManager.xfce is rather bloated

In this case one or more options could be implemented to control the set of packages.
Actually there are a few already.

I'm afraid there is no other way to go beside tracking where the package came from and disabling it if possible.
