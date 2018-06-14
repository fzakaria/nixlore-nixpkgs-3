From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: 1.98 -> 1.98a
Date: Thu, 14 Jun 2018 16:27:42 +0000
Message-ID: <42026.c397356633@nixpkgs.nixlore.dev>
In-Reply-To: <42026@nixpkgs.nixlore.dev>
References: <42026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42026#issuecomment-397356633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42026&attempt_id=a7d2b877-f992-48e9-9cb5-f2841a7a3b39)

The following builds were skipped because they don't evaluate on x86_64-darwin: blink1-tool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
