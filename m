From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.1.0 -> 8.2.1
Date: Tue, 28 Aug 2018 04:54:18 +0000
Message-ID: <45543.c416450963@nixpkgs.nixlore.dev>
In-Reply-To: <45543@nixpkgs.nixlore.dev>
References: <45543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45543#issuecomment-416450963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45543&attempt_id=7bc3c117-852c-43fe-9282-0b6b16e78a4e)

The following builds were skipped because they don't evaluate on x86_64-darwin: cups_filters

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
