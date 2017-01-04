From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 23:56:13 +0000
Message-ID: <21268.c270522500@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-270522500
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use super as long as your only goal is to manipulate the recipe of the package.

Great, this is exactly what I mean.

So one thing I like about my `__bootPackages` / `buildPackages` is they structure the package set to reflect structure of the bootstrap---one just conses on another stage. I thought a bit, and maybe something like:
```nix
let
  extendStage = f: rattrs: self: let
      super = { buildPackages = rattrs self.buildPackages; };
    in super // f self super;
```
Thinking some more that's just 
```nix
let
  hoistStage = rattrs: self: { buildPackages = rattrs self.buildPackages; };
  extendStage = f: rattrs: extend f (hoistStage rattrs);
```
I'm not sure I got this exactly right, but am now far more optimistic we can have the best of both worlds, @nbp!
