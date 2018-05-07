From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf: 3.3.1 -> 3.3.2
Date: Mon, 07 May 2018 12:31:29 +0000
Message-ID: <40117.c387049804@nixpkgs.nixlore.dev>
In-Reply-To: <40117@nixpkgs.nixlore.dev>
References: <40117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40117#issuecomment-387049804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40117&attempt_id=cea7b22a-b2a4-449c-84de-546ce501454f)

The following builds were skipped because they don't evaluate on x86_64-darwin: lispPackages.iolib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
