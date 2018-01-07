From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Sun, 07 Jan 2018 20:24:18 +0000
Message-ID: <18315.c355849815@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-355849815
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh But how do you keep `myEnvs.buildEnv` up-to-date when not using the `nix-shell`?  On my system, I have several Coq environments:

```
env-coq84
env-coq85
env-coq86
env-coq87
```

Thanks to `myEnvFun`, `nix-env -u --leq` will update all 4 and then `nix copy --to ssh://hermes` will copy all over (and their many dependencies) to my laptop for taking out of the home where I might not have Internet.

As as I can tell, just declaring the package sets in `config.nix` and invoking them with `nix-shell` when needed (a) won't keep them up-to-date until used and (b) won't copy them as part of my home environment's closure to the other machine.
