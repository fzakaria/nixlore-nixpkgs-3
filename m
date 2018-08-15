From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Wed, 15 Aug 2018 09:55:32 +0000
Message-ID: <44601.c413150123@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-413150123
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I understand the problem. Thanks for explaining.
The alternative is appealing to me, but list are known to not be modular, and I was wondering wether we could use an (free-form) attribute set of booleans to toggle plugins.

```nix
{ pkgs, ... }: {
   services.postgresql.packages = pkgs.postgresql10Packages;
   services.postgresql.plugins.postgis = true;
}
```

Then we can add a module assertion that all of the attributes provided that way are listed in the list of associated packages.

I think that we can provide a better error message than what Nix does by default when looking up attribute sets. Thus, not using `ps.postgris` should help us improve the error messages friendliness.
