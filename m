From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skhd: 0.0.12 -> 0.0.14
Date: Sun, 06 May 2018 13:00:30 +0000
Message-ID: <40014.c386877790@nixpkgs.nixlore.dev>
In-Reply-To: <40014@nixpkgs.nixlore.dev>
References: <40014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40014#issuecomment-386877790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40014&attempt_id=19c71816-482b-45f2-beeb-a3e50f6c15f6)

The following builds were skipped because they don't evaluate on x86_64-linux: skhd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
