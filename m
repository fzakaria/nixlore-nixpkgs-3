From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: wrap at-spi-bus-launcher
Date: Fri, 23 Aug 2019 03:43:19 +0000
Message-ID: <67320.c524160993@nixpkgs.nixlore.dev>
In-Reply-To: <67320@nixpkgs.nixlore.dev>
References: <67320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67320#issuecomment-524160993
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think, yeah gtk3 has no business being there. It is much more nuanced with dconf.lib.

Right, and currently we have to wrap gtk3's demos manually because the hook depends on it.

> concrete packages and there was only one practical backend on Linux, we are adding it everywhere. Icons are in similar situation but there are countless alternatives so I prefer for them to be chosen by user.

I agree on the case where there's many alternates, at least in the practical sense it's a case where that is acceptable.

> I am more and more skeptical with regards to wrapGAppsHook. I agree that it is convenient but it will gladly wrap all binaries with everything in inputs, even things only needed for tests. I would like to experiment with some more targeted methods like the AST modifications/Coccinelle.

Or wrappers in general. They're very convenient and we have them in qt now as well, but the drawbacks are pretty well observed at this point. Any alternatives or targeted methods like the AST modifications for gsettings could give us something more streamlined :+1:
