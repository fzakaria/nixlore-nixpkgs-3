From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Wed, 08 Jul 2020 14:21:49 +0000
Message-ID: <67510.c655551466@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-655551466
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I wonder if there is a way to avoid needing crystal2nix. I would prefer if there story of someone using crystal on nix would not be that different from crystal on other platform.

When installing crystal dependencies described in a shard.yml a shard.lock is generated. That will have for example the git tag or the commit ref if the dependency was a branch. 

When installing crystal dependencies with a shard.lock present that will be used. Nothing novel. I know that if the tag of a dependency is removed/changed the lock will be useless for reproducing. 

If shards would include always the git commit in the lock file and install from it, would that be enough to avoid needing crystal2nix? Or what else would be needed?
