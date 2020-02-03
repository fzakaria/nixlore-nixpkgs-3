From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig-checker: 2.0.2 -> 2.0.3
Date: Mon, 03 Feb 2020 18:26:09 +0000
Message-ID: <79145.c581550162@nixpkgs.nixlore.dev>
In-Reply-To: <79145@nixpkgs.nixlore.dev>
References: <79145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79145#issuecomment-581550162
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > fix package build as it's failing currently with module hash mismatch
> 
> That's strange, it has a `go.sum` file so the modules should be completely reproducible.
> 
> I don't have merge permissions so I can't merge this, but it looks good to me.

Sometimes the way the git objects are packed can affected the sha (generally only an issue with fetchgit+deepClone). Also darwin has some text unicode normalization which can also affect the sha.
