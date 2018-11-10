From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: 1.9.32 -> 1.9.33
Date: Sat, 10 Nov 2018 09:38:59 +0000
Message-ID: <50150.c437571409@nixpkgs.nixlore.dev>
In-Reply-To: <50150@nixpkgs.nixlore.dev>
References: <50150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50150#issuecomment-437571409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50150&attempt_id=92d25b8b-6d56-4295-9b71-b0192ceba67f)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-wm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
