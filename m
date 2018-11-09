From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: 1.6.65 -> 1.6.66
Date: Fri, 09 Nov 2018 15:19:03 +0000
Message-ID: <50027.c437391050@nixpkgs.nixlore.dev>
In-Reply-To: <50027@nixpkgs.nixlore.dev>
References: <50027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50027#issuecomment-437391050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50027&attempt_id=3656efcb-6eed-44ba-993f-a8c045f20321)

The following builds were skipped because they don't evaluate on x86_64-darwin: blender

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
