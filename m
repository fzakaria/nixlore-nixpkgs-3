From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 24.0.0 -> 25.0.0
Date: Fri, 13 Jul 2018 07:32:05 +0000
Message-ID: <43463.c404751312@nixpkgs.nixlore.dev>
In-Reply-To: <43463@nixpkgs.nixlore.dev>
References: <43463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43463#issuecomment-404751312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43463&attempt_id=007e615b-f9d7-4fb7-bf10-3a070d043164)

The following builds were skipped because they don't evaluate on x86_64-darwin: mkvtoolnix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
