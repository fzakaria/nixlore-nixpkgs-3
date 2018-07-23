From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate packageOverrides?
Date: Mon, 23 Jul 2018 03:07:39 +0000
Message-ID: <43266.c406926483@nixpkgs.nixlore.dev>
In-Reply-To: <43266@nixpkgs.nixlore.dev>
References: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266#issuecomment-406926483
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlays seem tricky to use correctly. Therefore I think deprecation at this point could on net cause more UX damage than non-deprecation. I'm thinking about the long-term user I met at a meetup a couple months ago who hadn't migrated yet. 🤔  

~~Right now, they aren't showing up for me on my mac in `nix-env -q` (despite adding the directory to my NIX_PATH; originally was using single file approach) altho I can install them OK, including with `nix-shell` or `nix-build` (might be better on NixOS machine).~~ (prolly just user error related to a package not having the proper attributes (more at https://gist.github.com/LnL7/570349866bb69467d0caf5cb175faa74#gistcomment-2655668)) 

Looks like https://github.com/NixOS/nixpkgs/issues/26487#issuecomment-365951435 ran into similar search problems altho I don't understand the fix. Admittedly search isn't absolutely necessary since I can read the overlay files. And https://github.com/NixOS/nixpkgs/issues/25264 has a long discussion about how to get overlays to be picked up by tools, but I don't see any sign of commits or docs to streamline the situation. Altho I guess https://nixos.wiki/wiki/Overlays has most of it?

Maybe hardening overlays and triaging / resolving the open issues on them (e.g., https://github.com/NixOS/nixpkgs/issues/24907 https://github.com/NixOS/nixpkgs/issues/28558 ) before deprecating?

And the existing docs on overlays could maybe be better as there are nuances that could to be called out a bit more strongly, e.g. single file needs to return a list while overlays in a directory are functions.
