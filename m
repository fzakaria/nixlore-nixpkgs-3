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

> Parsing workspaces is significantly more complex. We would have to build the dependency tree ourselves as we would have to get all dependencies of the selected workspace plus all other workspaces it depends on.
> 
> Not impossible but could also cause issues if not done correctly :/

Yeah that sounds like something we would like to avoid if possible :sweat_smile: 

I looked into it a bit more, and from what I can tell most of the bloat in vscode comes from pre-built binaries (e.g., `@anthropic-ai/claude-agent-sdk-linux-arm64`). I wonder if there's anything we can do about that. Deleting windows binaries could be a good start, even if it's a bit of a hack.

I don't think pnpm will fallback to building from source (is that even an option?) and even if it does, I'm not sure that's what we want.
