From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stella: 4.1.1 -> 6.1.1
Date: Tue, 07 Apr 2020 18:22:34 +0000
Message-ID: <84611.r389377449@nixpkgs.nixlore.dev>
In-Reply-To: <84611@nixpkgs.nixlore.dev>
References: <84611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84611#pullrequestreview-389377449
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] build package
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84611/build.nix
[3 built, 1 copied (1.6 MiB), 0.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84611
1 package built:
stella
```
- [x] output binary works and lets me play space invaders 👾👾👾

I think this derivation would vastly profit from using `enableParallelBuilding = true;`, since the compilation takes quite long on a single core. If the stella build system is able to cope with it, you should consider this option.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
