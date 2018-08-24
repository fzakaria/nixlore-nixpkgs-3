From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.31.0 -> 0.32.0
Date: Fri, 24 Aug 2018 11:35:50 +0000
Message-ID: <45576.c415733335@nixpkgs.nixlore.dev>
In-Reply-To: <45576@nixpkgs.nixlore.dev>
References: <45576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45576#issuecomment-415733335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45576&attempt_id=570051c7-bf4d-4716-801c-2d2bc803cd2d)

The following builds were skipped because they don't evaluate on x86_64-darwin: gparted

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
