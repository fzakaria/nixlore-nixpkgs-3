From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: 3.9.0 -> 3.10.0
Date: Sun, 05 Aug 2018 14:14:48 +0000
Message-ID: <44484.c410523019@nixpkgs.nixlore.dev>
In-Reply-To: <44484@nixpkgs.nixlore.dev>
References: <44484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44484#issuecomment-410523019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44484&attempt_id=587caf65-c257-4b99-8c8a-d9f02251ee9f)

The following builds were skipped because they don't evaluate on x86_64-darwin: openshift

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
