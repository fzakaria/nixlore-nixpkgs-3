From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Wed, 10 Feb 2016 14:09:27 +0000
Message-ID: <12203.c182390701@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-182390701
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar The problem is not reading the Nix expressions, it's writing the .drv files to disk. (There is also some slowness on the PostgreSQL side, but that's probably not too bad.)

Plot of `nixpkgs:trunk` evaluation time:

![nixpkgs-trunk-eval-time](https://cloud.githubusercontent.com/assets/1148549/12949237/1595eeb6-d007-11e5-8d77-ea89eafcdd92.png)

By comparison, this takes only 230s on my home computer (with SSD).

Number of jobs in the `nixpkgs:trunk` jobset:

![nixpkgs-trunk-size](https://cloud.githubusercontent.com/assets/1148549/12948838/e568e754-d004-11e5-8cdd-bbd824d37108.png)
