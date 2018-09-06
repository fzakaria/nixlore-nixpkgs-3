From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilix: 1.8.3 -> 1.8.5
Date: Thu, 06 Sep 2018 18:31:12 +0000
Message-ID: <46180.c419196593@nixpkgs.nixlore.dev>
In-Reply-To: <46180@nixpkgs.nixlore.dev>
References: <46180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46180#issuecomment-419196593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46180&attempt_id=70dfaeb9-d32a-4df8-9b52-9cad7a659f02)

The following builds were skipped because they don't evaluate on x86_64-darwin: tilix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
