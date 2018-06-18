From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.5 -> 2.5.6
Date: Mon, 18 Jun 2018 21:00:18 +0000
Message-ID: <42054.c398194067@nixpkgs.nixlore.dev>
In-Reply-To: <42054@nixpkgs.nixlore.dev>
References: <42054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42054#issuecomment-398194067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42054&attempt_id=9abb149e-3424-4336-a15e-c83ea13d6cb1)

The following builds were skipped because they don't evaluate on x86_64-darwin: balsa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
