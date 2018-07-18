From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.21.0 -> 1.21.1
Date: Wed, 18 Jul 2018 17:23:35 +0000
Message-ID: <43749.c406009943@nixpkgs.nixlore.dev>
In-Reply-To: <43749@nixpkgs.nixlore.dev>
References: <43749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43749#issuecomment-406009943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43749&attempt_id=86f27c5e-d4d2-483e-8ac8-21bb35fab071)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-panel

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
