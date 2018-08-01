From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix the build with poppler-0.67.0
Date: Wed, 01 Aug 2018 07:49:44 +0000
Message-ID: <44283.c409483451@nixpkgs.nixlore.dev>
In-Reply-To: <44283@nixpkgs.nixlore.dev>
References: <44283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44283#issuecomment-409483451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44283&attempt_id=b5ae9d75-5734-44df-bc9a-c04734de6494)

The following builds were skipped because they don't evaluate on x86_64-darwin: cups-filters, system-config-printer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
