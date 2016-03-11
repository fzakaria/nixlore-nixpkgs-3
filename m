From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] hypothesis: 1.14.0 -> 3.1.0
Date: Fri, 11 Mar 2016 12:44:22 +0000
Message-ID: <13835.c195351198@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835#issuecomment-195351198
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best option would be to fix errors as much as possible (which could require some work). An alternative would be to 1) rename `hypothesis` into `hypothesis1` 2) make sure that all derivations that did depend on  `hypothesis`  now depend on `hypothesis1` and then 3) introduce `hypothesis` with the desired version.

`hypothesis` could be an alias to `hypothesis3` but I am not sure if this will be the best option on the long run (we tend to prefer one version maintained).

Considering the amount of changes, the `python-wip` (build by this hydra instance https://headcounter.org/hydra/jobset/iElectric/python-wip) could be a good first destination.

Also, could it be possible to have 1 commit for each package update (makes it easier to track down)?
