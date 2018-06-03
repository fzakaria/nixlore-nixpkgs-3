From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.0 -> 0.10.2
Date: Sun, 03 Jun 2018 08:33:13 +0000
Message-ID: <41406.c394146272@nixpkgs.nixlore.dev>
In-Reply-To: <41406@nixpkgs.nixlore.dev>
References: <41406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41406#issuecomment-394146272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41406&attempt_id=61675d20-f6fb-439f-92ef-8ce88fd4e05a)

The following builds were skipped because they don't evaluate on x86_64-darwin: prosody

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
