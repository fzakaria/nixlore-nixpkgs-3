From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem: tarballs.nixos.org is too helpful
Date: Mon, 10 Sep 2018 07:03:40 +0000
Message-ID: <46432.c419809541@nixpkgs.nixlore.dev>
In-Reply-To: <46432@nixpkgs.nixlore.dev>
References: <46432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46432#issuecomment-419809541
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, fixed-output-derivations have their hashes based on the name (which is usually simply "source") and the output, not the input.

There are certainly source derivations just named `source` (e.g. fetchFromGitHub derivations without an explicit `name`), but in the case of e.g. `fetchurl`, and therefore in the case of e.g. the racket source, the name of the derivation comes from the basename of the URL:
```
$ nix-instantiate -E 'with import <nixpkgs> {}; fetchurl { url = http://example.com/; sha256="0000000000000000000000000000000000000000000000000000"; }' 2>/dev/null
/nix/store/n9pad0sw3xfycrqzcj1p2kngv3l7kqyw-example.com.drv
```
> we have gcroots for eg. `hello`, not `hello.src`.

Yeah, I guess for a small project it's easy to say "just set `keep-outputs` to `true`" (which I *think* would preserve those source outputs, right?), but for `nixpkgs` that might mean huge disk space needs?

Anyway, I think my point was that t.n.o was unintuitive to me, because I expected `fetchurl` caching to work like any other fixed-output derivation. I even prepared a patch to make sure `racket-minimal.src` would change its name when the racket version was bumped, before I realized that the existing implementation already did that and it was something else that threw it off.
