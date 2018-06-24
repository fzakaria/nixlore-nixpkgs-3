From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-session-manager: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 04:12:56 +0000
Message-ID: <42481.c399727594@nixpkgs.nixlore.dev>
In-Reply-To: <42481@nixpkgs.nixlore.dev>
References: <42481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42481#issuecomment-399727594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42481&attempt_id=4b33c640-021a-4b32-9ab2-f86f697d3bbc)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-session-manager

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
