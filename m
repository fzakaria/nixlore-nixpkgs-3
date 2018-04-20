From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.10.0 -> 1.11.1
Date: Fri, 20 Apr 2018 06:54:33 +0000
Message-ID: <39193.c382999246@nixpkgs.nixlore.dev>
In-Reply-To: <39193@nixpkgs.nixlore.dev>
References: <39193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39193#issuecomment-382999246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39193&attempt_id=2c977f4f-f422-44d2-91fb-c09a9acd4536)

The following builds were skipped because they don't evaluate on x86_64-darwin: qmapshack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
