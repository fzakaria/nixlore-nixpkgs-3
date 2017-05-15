From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.lumo-cljs: init at 1.5.0
Date: Mon, 15 May 2017 08:53:35 +0000
Message-ID: <25770.c301415671@nixpkgs.nixlore.dev>
In-Reply-To: <25770@nixpkgs.nixlore.dev>
References: <25770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25770#issuecomment-301415671
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The churn of node package updates is always quite big. This is unfortunate side effect comes from node2nix trying to remain as compatible with npm. node2nix, for example, deploys an entire package + dependencies as a single derivation.

Also, the package set is always updated as a whole, meaning that also dependencies of other packages will be updated.

Although I know this is not desirable, this is something we have to "live" with" at the moment.

I noticed that the travis CI job is failing, but seems to be caused by a Haskell package.

From my perspective, since the tool is end-user software and the expressions are properly regenerated, this update can go in.
