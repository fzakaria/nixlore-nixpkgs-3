From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.marco: 1.20.1 -> 1.20.2
Date: Tue, 19 Jun 2018 12:31:01 +0000
Message-ID: <42229.c398381966@nixpkgs.nixlore.dev>
In-Reply-To: <42229@nixpkgs.nixlore.dev>
References: <42229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42229#issuecomment-398381966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42229&attempt_id=814b4bc6-1fb6-4091-a987-18d60aac3534)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.marco

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
