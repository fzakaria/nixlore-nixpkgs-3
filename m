From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel.nix: ensure same kernel is used
Date: Wed, 20 Jan 2021 20:23:53 +0000
Message-ID: <87856.r572616529@nixpkgs.nixlore.dev>
In-Reply-To: <87856@nixpkgs.nixlore.dev>
References: <87856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87856#pullrequestreview-572616529
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The careless use of `super` is a common antipattern that you also see a lot in user overlays on the internet.  If in an overlay you do
```nix
self: super: {
  foobar = super.stdenv.mkDerviaton { ... };
}
```
this will prevent the user from overriding `stdenv` for that derivation and it's no longer possible to, e.g. build `foobar` with a different C compiler.  Overrides are simpler and don't have this problem. They compose and you can even do things like this
```nix
((nixos-shell.override { nix = nixFlakes; }).override { nix = nixStable; }).override { nix = nixUnstable; }
```
That's exactly what this PR proposes and therefore I approve!

Reviewed-by: hmenke <hmenke@users.noreply.github.com>
