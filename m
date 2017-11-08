From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 15:27:39 +0000
Message-ID: <31381.c342852254@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342852254
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg just out of interest: what do you think of the fetcher @yegortimoshenko built?

The latest NPM versions are deterministic, they secure their sources with SHA hashes and (IIRC) the NPM registry is immutable (no re-push/delete for published tags) since the left-pad incident, so it should be possible  to use NPM without fearing side-effects as soon as NodeJS 4 and 6 are EOLed, right?

However I'm a bit hesitant to use this approach for `zed` as I think it's better to bring this to a consistent state (by dropping npm2nix) for now and discuss such things in a seperate issue (as @yegortimoshenko built this, you might want to open one?)
