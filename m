From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 09:12:59 +0000
Message-ID: <7681.c98644182@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98644182
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm basically +1 on the idea, though I'm not sure whether we should be doing this in bash. It's a terrible (and slow) language if you're doing anything complicated, like string manipulation on lots of files. If you're going to generate a call to `awk`, you may as well do the whole thing in Perl :-)

@vcunat `propagatedBuildInputs` is kind of undesirable because it leads to implicit build-time dependencies, which might lead to unexpected build failures or missing features, e.g. if you have something like

```
buildInputs = [ foo ] ++ optional enableBar bar;
```

If this package has an implicit dependency on `xyzzy`, which is propagated by `bar`, then it will suddenly fail if `enableBar` is set to false.

It's kind of like `RPATH` vs `LD_LIBRARY_PATH` - the first is preferable in Nix because it doesn't require the user of a package to set up the environment.
