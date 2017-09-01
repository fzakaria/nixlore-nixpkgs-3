From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use impureEnvVars
Date: Fri, 01 Sep 2017 11:24:44 +0000
Message-ID: <28816.c326556821@nixpkgs.nixlore.dev>
In-Reply-To: <28816@nixpkgs.nixlore.dev>
References: <28816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28816#issuecomment-326556821
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nix `1.11.13`, I'm not using the daemon:
```
export IMPURE=iop; NIX_REMOTE='' nix-build -E 'with import <nixpkgs>{}; stdenv.mkDerivation {name="impure"; phases=["buildPhase"]; impureEnvVars=["IMPURE"]; buildPhase="env | grep IMPURE";}'
these derivations will be built:
  /nix/store/w6sqvd17f475g0pjl5a3sb8d15pf41xk-impure.drv
building path(s) ‘/nix/store/8y96bygg1xncd6vz75qc06fj4b7n48k6-impure’
building
impureEnvVars=IMPURE
buildPhase=env | grep IMPURE
builder for ‘/nix/store/w6sqvd17f475g0pjl5a3sb8d15pf41xk-impure.drv’ failed to produce output path ‘/nix/store/8y96bygg1xncd6vz75qc06fj4b7n48k6-impure’
error: build of ‘/nix/store/w6sqvd17f475g0pjl5a3sb8d15pf41xk-impure.drv’ failed
```
