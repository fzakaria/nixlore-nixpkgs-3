From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43.0 -> 0.44.0
Date: Sat, 29 Sep 2018 18:46:17 +0000
Message-ID: <46153.c425667226@nixpkgs.nixlore.dev>
In-Reply-To: <46153@nixpkgs.nixlore.dev>
References: <46153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46153#issuecomment-425667226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46153&attempt_id=0d2e5df9-91a6-46e8-9b73-663f7c431f8e)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
