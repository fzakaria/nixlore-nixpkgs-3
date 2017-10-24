From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: remove support for coq 8.7
Date: Tue, 24 Oct 2017 08:27:51 +0000
Message-ID: <30698.c338914191@nixpkgs.nixlore.dev>
In-Reply-To: <30698@nixpkgs.nixlore.dev>
References: <30698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30698#issuecomment-338914191
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been some time since I've wanted to document `coqPackages` in more details but if it's about to be redesigned, I'd better wait that this happens before.

There's something specific to Coq packages which isn't there for most languages AFAIK which is that we have lots of plugins which are very dependent on the version of Coq, and most of them do not try to provide a Makefile which would switch implementations based on which version of Coq is used but instead they provide several releases / branches. Library authors, on the contrary are encouraged to support several releases at once and generally do so.

If I understand @vbgl's suggestion correctly, the goal is to use this function when building the `coqPackages_8_x` set to only put the packages which have a corresponding version. That would be ideal indeed. A less perfect but good-enough solution would be to throw a clear evaluation error as early as possible as I did there: https://github.com/Zimmi48/nixpkgs/blob/coq-8-7/pkgs/development/coq-modules/bignums/default.nix (that's a derivation that I didn't submitted because I understand that @maximedenes has prepared something similar).
