From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Fri, 22 Jun 2018 15:48:52 +0000
Message-ID: <42371.c399488053@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-399488053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=82b2a385-57c2-4c60-a8e0-4b3c5b7c1aba)

The following builds were skipped because they don't evaluate on x86_64-darwin: breakpointHook, cntr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
