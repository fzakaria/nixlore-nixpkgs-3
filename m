From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 02:33:17 +0000
Message-ID: <50209.c1347661828@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1347661828
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried again and met my end at https://github.com/nix-community/poetry2nix/issues/878

We won’t need `pip` and `pip-tools` in a world where we’ve migrated to Poetry, so those can be left out. But I expect there are still other poetry2nix issues still to be addressed: the `subdirectory` field added in Poetry 1.2 will need to be supported in poetry2nix.

> I am working on converting the Zulip project to vanilla NPM to reuse `buildNpmPackage`,

That might be okay but needs some thought. Shouldn’t `yarn2nix` work with our existing Yarn packages?

Either way, we’ll want to keep the upstream package manager’s lock file (`yarn.lock` or `package-lock.json`) so we can inspect and update it with standard tools (`yarn` or `npm` CLI, Dependabot).
