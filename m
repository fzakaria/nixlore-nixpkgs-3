From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Force `doCheck` to be false when we are cross compiling
Date: Tue, 09 Jan 2018 20:05:16 +0000
Message-ID: <33603.c356398452@nixpkgs.nixlore.dev>
In-Reply-To: <33603@nixpkgs.nixlore.dev>
References: <33603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33603#issuecomment-356398452
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!  Bummer can't log without forcing a mass-rebuild :(.

I think the warning is absolutely worth the rebuild--although I'm happy if we tackle it separately and target staging with it or something (and not block this PR on it).

Do you know how such a warning might best be implemented?
Would it be a nix-level solution, modifying builder scripts, or blend of both?

I suppose if it's too much trouble re:complicating unrelated things, we don't "need" the warning.  Would be nice though :).

----

Also, TIL:

```
nix-repl> let hasA = { a ? 1, ...} @ args: args ? a; in { X = hasA { }; Y = hasA { a = 2; }; }
{ X = false; Y = true; }
```

And less surprisingly:

```
nix-repl> :p let hasA = { a ? 1, ...} @ args: { contains = args ? a; inherit a; }; in { X = hasA { }; Y = hasA { a = 2; }; }
{ X = { a = 1; contains = false; }; Y = { a = 2; contains = true; }; }
```

Neat!
