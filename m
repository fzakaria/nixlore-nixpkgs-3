From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: 20180427 -> 20180508
Date: Fri, 11 May 2018 16:00:00 +0000
Message-ID: <40366.c388407109@nixpkgs.nixlore.dev>
In-Reply-To: <40366@nixpkgs.nixlore.dev>
References: <40366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40366#issuecomment-388407109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40366&attempt_id=d3278cba-4f12-4e25-9fb1-2fc28589e1ae)

The following builds were skipped because they don't evaluate on x86_64-darwin: acpica-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
