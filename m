From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.14.0 -> 1.18.0-1
Date: Sun, 24 Jun 2018 19:38:19 +0000
Message-ID: <42359.c399781819@nixpkgs.nixlore.dev>
In-Reply-To: <42359@nixpkgs.nixlore.dev>
References: <42359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42359#issuecomment-399781819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42359&attempt_id=68876f64-e984-474d-8123-3a820912e0e6)

The following builds were skipped because they don't evaluate on x86_64-darwin: ecs-agent

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
