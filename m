From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate: example don't work
Date: Mon, 05 Nov 2018 18:28:51 +0000
Message-ID: <49774.c435982423@nixpkgs.nixlore.dev>
In-Reply-To: <49774@nixpkgs.nixlore.dev>
References: <49774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49774#issuecomment-435982423
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs.config.allowUnfree = true;` is also missing from the doc.

And yes, an example with `allowUnfreePackages` would be nice in the error. The system should be able to determine if nixos-rebuild or nix-env was executed, so it can just show the relevant example.

It could also include the package name directly.

For example:

```
error: Package ‘vscode’ in /... has an unfree license (‘unfree’), refusing to evaluate.

You can allow it by puttin this line into your configuration.nix:
nixpkgs.config.allowUnfreePackages = ["vscode"];

or allow all unfree packages using:
nixpkgs.config.allowUnfree = true;
```
