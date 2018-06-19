From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: 2.5.1 -> 2.6.0
Date: Tue, 19 Jun 2018 18:25:51 +0000
Message-ID: <42252.c398498401@nixpkgs.nixlore.dev>
In-Reply-To: <42252@nixpkgs.nixlore.dev>
References: <42252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42252#issuecomment-398498401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42252&attempt_id=8d9a2fe3-9ee0-4933-8b35-d88d1922a129)

The following builds were skipped because they don't evaluate on x86_64-darwin: lasso

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
