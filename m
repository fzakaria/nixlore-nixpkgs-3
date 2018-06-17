From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.3.1 -> 3.5.0
Date: Sun, 17 Jun 2018 17:46:24 +0000
Message-ID: <42100.c397894744@nixpkgs.nixlore.dev>
In-Reply-To: <42100@nixpkgs.nixlore.dev>
References: <42100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42100#issuecomment-397894744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42100&attempt_id=3bab8a03-b896-4e1d-9240-0f02bfc16867)

The following builds were skipped because they don't evaluate on x86_64-darwin: copyq

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
