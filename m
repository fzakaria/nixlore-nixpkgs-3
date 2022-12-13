From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 11:50:53 +0000
Message-ID: <50209.c1348354398@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1348354398
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried again and met my end at [nix-community/poetry2nix#878](https://github.com/nix-community/poetry2nix/issues/878)
> 
> We won’t need `pip` and `pip-tools` in a world where we’ve migrated to Poetry, so those can be left out. But I expect there are still other poetry2nix issues still to be addressed: the `subdirectory` field added in Poetry 1.2 will need to be supported in poetry2nix.

Unfortunately, `zulip_bots` has a dependency on pip. :'(
But, someone found the root cause of the issue, so I may get started again on that.

I think the `subdirectory` field is more or less working, but I would need to check.

> > I am working on converting the Zulip project to vanilla NPM to reuse `buildNpmPackage`,
> 
> That might be okay but needs some thought. Shouldn’t `yarn2nix` work with our existing Yarn packages?

Alas, `yarn2nix` is semi-broken, given it's stuck at Yarn v1 and cannot handle a lot of stuff, I met https://github.com/NixOS/nixpkgs/issues/174114 and frankly, I have no idea what is going on.

> Either way, we’ll want to keep the upstream package manager’s lock file (`yarn.lock` or `package-lock.json`) so we can inspect and update it with standard tools (`yarn` or `npm` CLI, Dependabot).

Yes, but we won't need to commit it upstream (in nixpkgs) to package it, whereas `yarn2nix` force to commit the `yarn.nix`.
It will be easier to accept upstream through `buildNpmPackage` IMHO.
