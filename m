From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox-review broken with nix-shell --pure
Date: Wed, 28 Mar 2018 19:01:16 +0000
Message-ID: <37970.c376999285@nixpkgs.nixlore.dev>
In-Reply-To: <37970@nixpkgs.nixlore.dev>
References: <37970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37970#issuecomment-376999285
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty common issue. See discussion in madjar/nox#19. Most likely you will have to set LC_ALL in nix-shell:

```
export LC_ALL=en_us.UTF-8
```

Technically LC_ALL is an impurity that --pure will overwrite (run printenv inside nix-shell to see what is provided). It's not very easy to solve because we don't want things from your environment "leaking" into nix-shell for build purposes (although there are a few exceptions see https://github.com/NixOS/nix/blob/12913ccf454c1bc82a51c59872f8185b40c533c5/src/nix-build/nix-build.cc#L371). Maybe we should add LC_ALL as a keep var? Although for now I would suggest just leaving out '--pure'.
