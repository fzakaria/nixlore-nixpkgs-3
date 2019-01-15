From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Tue, 15 Jan 2019 22:24:05 +0000
Message-ID: <41147.c454575146@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-454575146
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst That's a really good idea! It's unfortunate so little fetches will use Nix this way. Your statistics do show what has the biggest impact to tackle to get Nix fetch dependencies. `postFetch` doesn't seem like a straightforward one to resolve, but mirror support could be a good first step.

Apart from those issues, I looked into getting netrc into fetchurl via overlay, but it all felt confusing and dirty to do it that way. I thought I ran into the solution that would force me to allow a sandbox to access my netrc file. As it includes really private information, that wasn't something I'd like to recommend to coworkers.

That said, I'm still a bit hesitant to just close this PR, as it does give some more motivation to implement (for instance) mirror support in Nix.
