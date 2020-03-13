From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Fri, 13 Mar 2020 17:16:10 +0000
Message-ID: <77752.c598828094@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-598828094
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For languages like C/C++/Python/Haskell/JavaScript that are dynamically linked
or scripting languages, it makes sense to have all of the libraries in the
dependency graph represented as discrete Nix packages, since these all have to
be installed to the user's machine, and in that case it's nice to avoid
duplication.

For statically linked application binaries where the upstream community has a
strong bias towards vendoring via lockfiles, there are significant gains in
simplicity/consistency if we take advantage of that [1]. That said, there's a big
risk that the tool doing the vendoring itself will change how it produces the
vendor directories, resulting in us losing all of our fixed-output derivation
hashes.

My personal opinion is that the gain in simplicity and reduction of maintenance
cost within NixPkgs outweighs the cost, but this is a debatable opinion
[2]. Note that bloating the size of the NixPkgs git repo with generated files is
not a free action, because it is already 1GB+ and cloning it takes a long time,
particularly on slow connections. With builtins fetchers or CI, cloning it may
need to be done more often than just the first time a user installs Nix on their
workstation and starts hacking on the code, so it's not a one-time cost either.

One thing I will say though: these builds *are* pure and *are* bitwise
deterministic / reproducible [3]; it's just that the dependency graph is
course-grained, rather than fine-grained. For statically linked applications,
this has implications on build farm efficiency, but no implications for
end-users.

[1] For more information on these tradeoffs, this talk from NixCon gives an
    excellent overview: https://www.youtube.com/watch?v=nXDumHZI2zg
[2] https://github.com/NixOS/nix/issues/2270
[3] For Rust specifically, as part of https://github.com/NixOS/nixpkgs/issues/79975
    we have also installed poison pills into the build phase to ensure that the
    FOD `cargoDeps` exactly matches the FOD `src`.
