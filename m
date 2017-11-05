From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: rename to nix-unstable
Date: Sun, 05 Nov 2017 04:25:39 +0000
Message-ID: <30880.c341948328@nixpkgs.nixlore.dev>
In-Reply-To: <30880@nixpkgs.nixlore.dev>
References: <30880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30880#issuecomment-341948328
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, as a user who really likes the ideas of isolation and reproducibility involved in Nix (e.g. being able to roll back pretty much anything and easily uninstall if need be) but doesn't know much about how it actually works beyond the conceptual "treat package builds as pure functions"\*, I'd love to see some way to choose both:

- Whether `nix-env -q` includes or does not include pre-releases (which may be inappropriate for unstable versions of packages but do have their place in my experience), and
- Whether `nix-env -q` shows the altogether latest version of a package or the latest within some range such as "semver major" (e.g. with NodeJS I am on the `8.x.y` long-term support line for now and would like to see new releases of that version while ignoring the `9.x.y` line until I'm ready for the bleeding edge)

But I'll admit to having a vague impression that even using the imperative CLI API on other OSes (e.g. Mac) the installed packages might be in some kind of "expression file" that I haven't yet looked for to see if I can specify version ranges (which would resolve the second use case)...

In the meantime, I came up with a workaround for the pre-release versions: `nix-env -qc && nix-env -qc | grep pre | sed 's/[-0-9.]*[[:space:]].*pre.*//' | xargs nix-env -qa` in place of `nix-env -qc`. Not pretty, but effective for that particular case!

\*(Seriously, though, big shout out to everyone who's made Nix happen. The difficulty of being sure of what packages are doing in other systems has been a pet peeve of mine for years, and it's always fantastic discovering people already working with solutions to problems like that!)
