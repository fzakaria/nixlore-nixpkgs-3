From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.0 -> 1.20.2
Date: Wed, 28 Mar 2018 10:01:05 +0000
Message-ID: <37980.c376831395@nixpkgs.nixlore.dev>
In-Reply-To: <37980@nixpkgs.nixlore.dev>
References: <37980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37980#issuecomment-376831395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37980&attempt_id=e528102a-2e0b-4f5b-bdc9-2cb976304d0e)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-control-center

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
