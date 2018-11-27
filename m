From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-editors: 2018.2 -> 2018.3
Date: Tue, 27 Nov 2018 14:00:55 +0000
Message-ID: <51108.c442068146@nixpkgs.nixlore.dev>
In-Reply-To: <51108@nixpkgs.nixlore.dev>
References: <51108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51108#issuecomment-442068146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51108&attempt_id=f779c239-e8d0-402b-8253-62c37af50541)

The following builds were skipped because they don't evaluate on x86_64-darwin: jetbrains.idea-community

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
