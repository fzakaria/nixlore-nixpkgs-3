From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.clean-css: rename to clean-css-cli
Date: Tue, 09 Jun 2020 04:34:15 +0000
Message-ID: <84577.c641022056@nixpkgs.nixlore.dev>
In-Reply-To: <84577@nixpkgs.nixlore.dev>
References: <84577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84577#issuecomment-641022056
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Landed as 9a47504fe7cff237d8ecb1c87b21b601ef03f335

> @veprbl how often does someone run `./generate.sh` for the node package set?

If you are asking for a suggestions, I'm not sure what to tell you. While I was applying this PR and another one, some other upstream dependencies had already been bumped. The way it is now, any PR that regenerates node-packages.nix will pick up irrelevant changes that would always lead to merge conflicts. Perhaps, it would work a bit more predictably if node2nix could fetch some specific snapshot of the npm registry.
