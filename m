From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Elm: widen language-glsl dependency, pick up minor updates
Date: Sat, 15 Sep 2018 21:23:34 +0000
Message-ID: <46710.c421637150@nixpkgs.nixlore.dev>
In-Reply-To: <46710@nixpkgs.nixlore.dev>
References: <46710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46710#issuecomment-421637150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46710&attempt_id=dfa3d8ba-8940-46f6-a5fe-6cd525c8cfa2)

The following builds were skipped because they don't evaluate on aarch64-linux: elmPackages.elm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
