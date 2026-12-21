From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: 3.7.0 -> 3.8.0
Date: Mon, 21 Dec 2026 01:49:05 +0000
Message-ID: <605196.c7898977665@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196#issuecomment-7898977665
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221014905.6oTmjrqYVVRAE_upFBcPzJssAp_d0y8Hz44F2OXOHGU@z>

> > Best guess is the pnpm dependencies hash changed, did you update using nix-update or manually?
> 
> Manually. I dunno what nix-update is not how it works. Sorry about that!

Typically when you update a package in nixpkgs that has an update script, you want to use that instead of manually.  What I do is go to the root of a nixpkgs checkout and run

`GITHUB_TOKEN=$(gh auth token) nix-shell maintainers/scripts/update.nix --argstr package millennium --argstr skip-prompt true`
