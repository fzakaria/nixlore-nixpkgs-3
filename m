From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Propagate cabal dependencies to user env
Date: Mon, 18 Nov 2013 19:24:41 +0000
Message-ID: <1240.c28729072@nixpkgs.nixlore.dev>
In-Reply-To: <1240@nixpkgs.nixlore.dev>
References: <1240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1240#issuecomment-28729072
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that `propagatedBuildInputs` might include other, non-Haskell packages, which we might want to filter from `propagatedUserEnvPkgs`. In `ghcWithPackages`, the function

```
isHaskellPkg  = x: (x ? pname) && (x ? version);
```

is used to filter non-Haskell entries from the list. Maybe this would work here, too?

EDIT: It might be even simpler to include just `buildDepends` in the `propagateUserEnvPkgs`.

Forget about the idea of modifying the wrapper instead of Cabal builder I mentioned earlier. I just realized that this won't work, because the Cabal package.conf files don't record the paths of the dependencies. So we really do need them in the user profile.
