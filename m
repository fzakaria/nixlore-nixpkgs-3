From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Wed, 05 Dec 2018 22:40:49 +0000
Message-ID: <50665.c444679461@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-444679461
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nixpkgs-update (or some other bot) should also have the capability to run scripts with a defined interval. There are a lot of packages that have update scripts (Spotify and Steam come to mind).

Maybe nixpkgs-update could have both backends (to determine which packages need updating, like repology, rss, github releases, etc) and front-ends (to do the actual updates. This would include the current updater and update-scripts)

Preferably both of these would be configurable from within the package definition (probably from the `meta` field?).

<!-- ```
meta = with lib; {
  update = with lib.updates; {
    script = ./upgrade.py;
    when = src.releases; // or monthly, or repology, or whatever
  };
};
``` -->
