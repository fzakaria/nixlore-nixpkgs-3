From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed: 0.4.0 -> 0.4.1
Date: Tue, 19 Jun 2018 05:57:05 +0000
Message-ID: <42207.c398283007@nixpkgs.nixlore.dev>
In-Reply-To: <42207@nixpkgs.nixlore.dev>
References: <42207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42207#issuecomment-398283007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42207&attempt_id=778bccd1-5ad8-4826-acf7-193edd7a11e1)

The following builds were skipped because they don't evaluate on x86_64-darwin: uptimed

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
