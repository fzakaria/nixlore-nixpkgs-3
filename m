From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vifm: 0.9.1 -> 0.10
Date: Sun, 18 Nov 2018 06:49:51 +0000
Message-ID: <50544.c439671894@nixpkgs.nixlore.dev>
In-Reply-To: <50544@nixpkgs.nixlore.dev>
References: <50544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50544#issuecomment-439671894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50544&attempt_id=4d68c242-34c2-4f4b-8773-f251c39c99ff)

The following builds were skipped because they don't evaluate on x86_64-darwin: vifm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
