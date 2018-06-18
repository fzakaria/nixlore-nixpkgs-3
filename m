From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.39 -> 2.40
Date: Mon, 18 Jun 2018 20:45:46 +0000
Message-ID: <42042.c398189807@nixpkgs.nixlore.dev>
In-Reply-To: <42042@nixpkgs.nixlore.dev>
References: <42042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42042#issuecomment-398189807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42042&attempt_id=72d6ba2a-cbb7-4349-981b-291dd66e7cd3)

The following builds were skipped because they don't evaluate on aarch64-linux: selendroid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
