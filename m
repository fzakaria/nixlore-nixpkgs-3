From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 29 Dec 2026 11:23:37 +0000
Message-ID: <531657.c8183841424@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8183841424
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229112337.Vkm4T4mH_I2VkauNb_7evlfGrBO1XVnSjRc6vdx5xrc@z>

> Parsing workspaces is significantly more complex. We would have to build the dependency tree ourselves as we would have to get all dependencies of the selected workspace plus all other workspaces it depends on.
> 
> Not impossible but could also cause issues if not done correctly :/

Yeah that sounds like something we would like to avoid if possible :sweat_smile: 

I looked into it a bit more, and from what I can tell most of the bloat in vscode comes from pre-built binaries (e.g., `@anthropic-ai/claude-agent-sdk-linux-arm64`). I wonder if there's anything we can do about that. Deleting windows binaries could be a good start, even if it's a bit of a hack.

I don't think pnpm will fallback to building from source (is that even an option?) and even if it does, I'm not sure that's what we want.

---

EDIT: I looked into `fetchNpmDeps` and it appears to use the exact same disk space (as expected). I think the way forward for now would be one of:
- ignore the problem
- yet again increase hydra size limit (infra will hate us, probably)
- for the packages that go over 4GB, add a hacky `postInstall` that depends some unneeded dependencies (e.g., windows binaries)

I also wonder if cache.nixos.org is hard-linking duplicate files, as that would help with storage concerns a lot.
