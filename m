From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override haskellPackages.binary
Date: Sun, 15 Oct 2017 11:49:44 +0000
Message-ID: <30355.c336706257@nixpkgs.nixlore.dev>
In-Reply-To: <30355@nixpkgs.nixlore.dev>
References: <30355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30355#issuecomment-336706257
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is because `binary` is a boot package that can't be overriden, much like `transformers`, `base` itself, `containers` etc.
```nix
((import <nixpkgs> {}).haskellPackages.override { overrides = self: super: { containers = super.callHackage "binary" "0.8.5.1" {}; }; }).containers
```
is the problem in a one-liner for `nix-repl`.
