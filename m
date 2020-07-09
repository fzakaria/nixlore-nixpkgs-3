From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Thu, 09 Jul 2020 10:46:38 +0000
Message-ID: <67510.c656055130@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-656055130
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru I think your lock file transformer function wouldn't work for nixpkgs because of `builtins.fetchGit`, which does eval time fetching and would therefore slow down hydras evaluation.

And ideally we wouldn't have to do IFD or code generation also (which is the case with poetry2nix). IFD is no good for nixpkgs and code generation is more maintenance.

With the points I mentioned above both of these problems wouldn't be there.
