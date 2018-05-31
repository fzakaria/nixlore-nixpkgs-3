From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.05.21.00 -> 2018.05.28.00
Date: Thu, 31 May 2018 01:49:42 +0000
Message-ID: <41294.c393375574@nixpkgs.nixlore.dev>
In-Reply-To: <41294@nixpkgs.nixlore.dev>
References: <41294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41294#issuecomment-393375574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41294&attempt_id=60e6c75f-18c2-41df-ab0f-20ce5f0dee81)

The following builds were skipped because they don't evaluate on x86_64-darwin: folly

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
