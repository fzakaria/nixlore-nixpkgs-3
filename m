From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 12 Mar 2020 17:27:03 +0000
Message-ID: <80582.c598314691@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#issuecomment-598314691
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could rename `combination` to [`intersection`](https://en.wikipedia.org/wiki/Intersection_type).
However, I think it's more ergonomic to keep the option values outside of the generic attributes, which `combination`/`intersection` doesn't allow by itself, because it can't know which is which. So perhaps it's better to make the module system return the unused definitions and allow those to be typed and merged?

    submoduleWith {
      allowUndeclaredAs = attrsOf string; # or something like `atoms` from the branch
      mergeUndeclared = recursiveUpdate; # or opts: attrs: opts // { _undeclared = attrs; }
      ...
    }

The module system can then gather up the undeclared definitions, check and merge them. The default value for `allowUndeclaredAs` is the current check: no definitions allowed.
`mergeUndeclared` is like `resultMerge`.
So the difference this achieves is that `attrsOf string` is applied only to the generic attributes, so that `mergeUndeclared` doesn't need to duplicate logic to tolerate option values for things like `packageOverrides`.

I liked the elegance of something like `combination`, but it seems like this and `addCheck` already cover its use cases.
