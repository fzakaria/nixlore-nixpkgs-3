From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: introduce and use `dontRecurseIntoAttrs`
Date: Fri, 21 Feb 2020 19:20:13 +0000
Message-ID: <56105.c589796707@nixpkgs.nixlore.dev>
In-Reply-To: <56105@nixpkgs.nixlore.dev>
References: <56105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56105#issuecomment-589796707
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else is coming here from Google, `dontRecurseIntoAttrs` and its sibling `recurseIntoAttrs` are functions that are intended to provide metadata/semantic context for nix-env and anyone reading the code.

---

## `recurseIntoAttrs`

The idea behind `recurseIntoAttrs` is that if you're looking for a derivation using nix-env, the search will recurse into top-level attributes that are objects. It achieves this by adding the attribute `recurseForDerivations = true;` to whichever set is wrapped by the function, which nix-env picks up on when running queries.

For example, [`nixpkgs.webos` contains several sub-attributes like `novacom`, `novacomd`, etc.](https://github.com/NixOS/nixpkgs/blob/20.03-beta/pkgs/top-level/all-packages.nix#L1041-L1046) Thanks to the fact that `webos` is wrapped with `recurseIntoAttrs`, searching for any of those sub-attributes will yield the full attribute path:

```
$ nix-env -qaP novacom
nixos.webos.novacom  novacom-18
```

Whereas if you didn't wrap `webos` with `recurseIntoAttrs`, you would see something like this, because nix-env would only search for your derivation at the top level:

```
$ nix-env -qaP novacom
error: selector 'novacom' matches no derivations
```

---

## `dontRecurseIntoAttrs`

So then what does `dontRecurseIntoAttrs` do?

At the moment, nothing: it's an identity function that merely returns whatever is passed into it. Since nix-env's default behavior is to _not_ recurse into top-level attributes, it will simply, well, not recurse into an attribute when wrapped with `dontRecurseIntoAttrs`.

That's not to say that it's pointless. Marking an attribute with `dontRecurseIntoAttrs` will:

- Lend emphasis to the fact that an attribute should _not_ be recursed into while searching for derivations
- More importantly, allow overriding the function so that you _can_ recurse into all attributes wrapped in `dontRecurseIntoAttrs`, which can be useful during development

The second point is the main reason behind `dontRecurseIntoAttrs`. At the moment, its applicability is limited by the fact that the vast majority of packages aren't wrapped with `dontRecurseIntoAttrs`, so overriding it to act like `recurseIntoAttrs` won't have much effect.
