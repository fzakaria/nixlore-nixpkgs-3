From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: 0.17.2 -> 0.18.3
Date: Mon, 19 Nov 2018 04:18:23 +0000
Message-ID: <50667.c439767183@nixpkgs.nixlore.dev>
In-Reply-To: <50667@nixpkgs.nixlore.dev>
References: <50667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50667#issuecomment-439767183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50667&attempt_id=20db1c20-0581-48a5-b8a2-f347ddbd0968)

The following builds were skipped because they don't evaluate on x86_64-darwin: opencascade

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
