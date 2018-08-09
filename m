From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yi: fix build
Date: Thu, 09 Aug 2018 20:49:29 +0000
Message-ID: <44830.c411892225@nixpkgs.nixlore.dev>
In-Reply-To: <44830@nixpkgs.nixlore.dev>
References: <44830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44830#issuecomment-411892225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44830&attempt_id=7f9c392f-c9cc-44df-bdd6-72c9faf59a2b)

The following builds were skipped because they don't evaluate on aarch64-linux: yi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
