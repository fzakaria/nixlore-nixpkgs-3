From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 18 Sep 2019 08:23:31 +0000
Message-ID: <53843.c532577337@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-532577337
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's possible to reuse `desktopManager.default` for selecting sessions from `sessionPackages`. But we still need to construct a `defaultSession` for lightdm/sddm which require the same logic as in `displayManager.defaultSession` (ie. checking if the name cannot be found in `displayManager.session.names` it's available in `displayManager.sessionPackages`).

So thinking on this some more I think it might be better to stick with an explicit `defaultSession` that the various display managers can use without trouble. The downside would be users who've set `desktopManager.default = "gnome"` which now would fail with an unhelpful error message. And somewhat a proliferation of similar options.

So I guess the question is this:
Do we want to select default sessions using `desktopManager.default` (and `windowManager.default`) or add a unified option that can override these?
