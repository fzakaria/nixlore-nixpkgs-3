From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.37 -> 0.38
Date: Wed, 08 Aug 2018 08:56:53 +0000
Message-ID: <44688.c411336434@nixpkgs.nixlore.dev>
In-Reply-To: <44688@nixpkgs.nixlore.dev>
References: <44688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44688#issuecomment-411336434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44688&attempt_id=363af9ac-9a76-4ec2-9ba7-72cff2c286e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: spectre-meltdown-checker

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
