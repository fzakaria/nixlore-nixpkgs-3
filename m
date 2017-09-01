From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use impureEnvVars
Date: Fri, 01 Sep 2017 13:34:33 +0000
Message-ID: <28816.c326581355@nixpkgs.nixlore.dev>
In-Reply-To: <28816@nixpkgs.nixlore.dev>
References: <28816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28816#issuecomment-326581355
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a bug in the first example. You're not creating ```$out```. Try this:
```
export IMPURE=iop; nix-build -E 'with import <nixpkgs>{}; stdenv.mkDerivation {name="impure"; phases=["buildPhase"]; impureEnvVars=["IMPURE"]; buildPhase="env | grep IMPURE > $out";}'
```
