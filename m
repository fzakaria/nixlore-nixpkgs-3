From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use impureEnvVars
Date: Fri, 01 Sep 2017 13:58:38 +0000
Message-ID: <28816.c326587400@nixpkgs.nixlore.dev>
In-Reply-To: <28816@nixpkgs.nixlore.dev>
References: <28816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28816#issuecomment-326587400
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor yes. Sorry, i let this bug  since I was only interested by the build phase output.
@bjornfor do you have the IMPURE varaible in the output?
```
export IMPURE=iop; nix-build -E 'with import <nixpkgs>{}; stdenv.mkDerivation {name="impure"; phases=["buildPhase"]; impureEnvVars=["IMPURE"]; buildPhase="env | grep IMPURE > $out";}' ; cat result
/nix/store/q9nn6skk2v1x812v9dp2kczwsdg3ay5y-impure
impureEnvVars=IMPURE
buildPhase=env | grep IMPURE > $out
```
