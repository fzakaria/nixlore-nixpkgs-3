From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableParallelBuilding should be enabled by default
Date: Mon, 29 Dec 2014 11:46:19 +0000
Message-ID: <5489.c68251202@nixpkgs.nixlore.dev>
In-Reply-To: <5489@nixpkgs.nixlore.dev>
References: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68251202
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I understand that we don't (based on the large number of packages that enable it explicitly). I wasn't able to determine that though. Line 661 in `pkgs/stdenv/generic/setup.sh`, 

```
${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}} \ 
```

indicated that the default is a serial build. I couldn't find `enableParallelBuilding` to be set globally.

Also, I think that we do have three states: Per package, `enableParallelBuilding` is [set to true], [set to false], [unset]. This bug is about the behavior for [unset].

@peti Parallel building has advantages unless your workload is "build everything" (i.e. hydra; although you might have advantages there as well if your dependency graph is degenerate enough). I understand that our current setup allows for building multiple independent packages in parallel (vs building a given individual package in parallel). So unless you have a large number of threads/processes in parallel there is no difference. However, this reasoning is disregarding the critical chain. Degenerate example of dependency chain: [package] -> A -> B -> C -> D -> ... .   Unless s.o. enabled parallel building for all of these, the compilation order is D,C,B,A, each with `-j1`. Unless you happen to have independent compilations running, you're wasting resources.

Does this make sense to you? Am I misunderstanding our setup?
