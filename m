From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Wed, 24 Jul 2019 11:03:16 +0000
Message-ID: <65275.c514586726@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-514586726
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue then becomes that you have to put generated nix files in git, and these can be very large. Do you have any ideas how this could be solved? I had some ideas about using git lfs or some content addressable storage, like ipfs.

The best solution that I know of is to extend the nix capabilities to allow recursive nix calls. Recursive Nix is when nix is being called from inside a derivation. I would look a little bit like this:

```nix
stdenv.mkDerivation {
  pname = "xxx";
  version = "1.2.3";
  src = fetchFromGitHub { ... };
  buildPhase = ''
    nix-build -I nixpkgs=${pkgs.path} ./default.nix
     # or ${./inner.nix} if upstream doesn't have a default.nix or we don't want to use it
  '';
  installPhase = ''
    ln -s $(readlink ./result) $out
  '';
}
```
(obviously we would extract this pattern in a new `pkgs.mkRecursive` function)

The nice thing here is that import-from-derivation can be allowed in the inner build. It's not going to affect `nix-env -qaP`. And the lockfile is sourced directly from upstream instead of having to duplicate it in nixpkgs. And if upstream has already packaged the project with nix we can also defer that to them (except the meta and passthru attributes).

So overall it would make hydra builds a bit slower because nixpkgs has to be re-evaluated again on each build. For the users, the nixpkgs evaluation becomes faster because the complicate IFD happens only at build time. If we start using nix files from upstream it might make refactoring of nixpkgs a bit harder. Package dependencies are harder to follow since they are not passed to the outer default.nix.
