From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Thu, 07 Nov 2019 13:30:28 +0000
Message-ID: <70138.r313315661@nixpkgs.nixlore.dev>
In-Reply-To: <70138@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#pullrequestreview-313315661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `mkIf false`

I don't think this *needs* to be part of this PR, but I'd like to share my thoughts.

We could add an 'empty' or 'placeholder' value to the type in cases where `mkIf false ...` *can* be assigned a sane value. It is up to the consuming code to handle this case correctly though.
It requires some care from the module author though, because the 'empty' object must be treated the same as an attribute that doesn't exist.

In my implementation (thanks Domen for linking) I wrote a single generic function that can do both. In hindsight that approach complicated the code unnecessarily. If it's implemented it should probably be a separate type `lazyAttrsWithDefault emptyValue t`.

I wrote it that way to make the type to match the capability of `attrsOf` as closely as possible but I'm not certain that it's a useful niche to fill.
