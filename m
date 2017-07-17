From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 17 Jul 2017 20:19:23 +0000
Message-ID: <27427.c315870694@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-315870694
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, if we want to keep my change, Nix can be compatible with both the old and the new by reading in the entire file and breaking on white-space (in a double loop for example).

I think it would be better just to use `buildEnv` from Nixpkgs for `nix-env`. Note that Nix already depends on Nixpkgs because `nix-shell` uses `runCommand`. Making Nix compatible with both conventions doesn't suit the purpose of allowing spaces in store paths.

Arguably, Nix should not depend on Nixpkgs at all, but if it's going to, it should at least depend on high-level interfaces.

> I would be happy to make the patch or the reversion.

I may be alone, but I would prefer not to revert this. I think newline-separated lists is the correct way to do it and ultimately the way we must go. We have already had one rebuild due to this, I would hate to revert it, incur another rebuild, and then eventually bring it back and get another rebuild.
