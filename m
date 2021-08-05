From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `private` option to `fetchFromGitLab`
Date: Thu, 05 Aug 2021 08:28:35 +0000
Message-ID: <43583.c893270290@nixpkgs.nixlore.dev>
In-Reply-To: <43583@nixpkgs.nixlore.dev>
References: <43583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43583#issuecomment-893270290
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srghma, it is related to caching, which is controlled with `tarball-ttl` nix option. There are another issues:
- existing store path is not recognized by nix without a supplementing cache entry in ~/.cache/nix/*.sqlite in the absence of which a git clone will happen preventing offline workflow
- as a consequence, paths fetched with `builtins.fetchGit` cannot be substituted from binary cache (more precisely nix does not know what to substitute without cache entry for specific fetchGit invocation)
