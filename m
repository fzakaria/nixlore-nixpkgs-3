From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Thu, 20 Jul 2023 16:54:43 +0000
Message-ID: <49862.c1644267274@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1644267274
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Only switching from `builtins.fetch*` to `pkgs.fetchFromGithub` and other `pkgs.fetchzip`-derived things will not cause a rebuild.
> 
> You're right, it's only for these fetchers, but the problem still exists for them: After this PR, `pkgs.fetchFromGitHub` will by default use a non-"source" name, while `builtins.fetchTarball` for the same URL will use "source". And this is a very commonly used fetcher, I can guarantee you it breaks various things out there.
> 
> > True. But switching to -source everywhere in Nixpkgs would cause the same problem of "out-of-tree derivations have broken sourceRoots now".
> 
> Yeah I'm not proposing that either. We shouldn't do anything that breaks backwards compatibility generally. Fact remains that this PR breaks backwards compatibility.

While I am not sure this PR is a good idea given the scale of the breakage, where is the contract for API breakage for this stuff regarding nixpkgs? I'm not sure who put this rule somewhere given that nixpkgs is mostly an unversioned API with constant breakages, I'm not sure it is also a good idea.

If anything, we can start enforcing this rule when we will have proper tools to break backward compatibility on the long term.
