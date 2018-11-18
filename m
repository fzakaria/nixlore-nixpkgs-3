From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.9.0 -> 18.11.0
Date: Sun, 18 Nov 2018 10:36:38 +0000
Message-ID: <50572.c439682737@nixpkgs.nixlore.dev>
In-Reply-To: <50572@nixpkgs.nixlore.dev>
References: <50572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50572#issuecomment-439682737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50572&attempt_id=6c6ed81b-0d6e-41c6-9f22-30384db2fad7)

The following builds were skipped because they don't evaluate on x86_64-darwin: smtube

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
