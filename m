From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 17 Feb 2020 19:46:56 +0000
Message-ID: <78501.c587135445@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-587135445
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root "issue" here is that `fetchFromGitHub` (and a couple other fetchers) will give the fixed-output derivation the name `source` if no other is provided, which almost none of them do:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L3

However, since users *can* provide a different name, and since a couple of the fetchers do, I think it's good practice for us to not rely on that particular implementation detail of `fetchFromGitHub`.  We do have workarounds like `ln -s ${name} source`, which we can do at an individual package level, but I don't think we can do that at an infra level, since we don't know (nor should we) the given name of the `src` attribute's package.  

Using a glob to be generic seems like the right approach to me philosophically; the trick is thinking of what weird edge conditions might exist and making it robust in https://github.com/NixOS/nixpkgs/pull/80262
