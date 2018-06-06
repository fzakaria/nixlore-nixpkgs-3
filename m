From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.16 -> 0.02.17
Date: Wed, 06 Jun 2018 05:41:33 +0000
Message-ID: <41531.c394946629@nixpkgs.nixlore.dev>
In-Reply-To: <41531@nixpkgs.nixlore.dev>
References: <41531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41531#issuecomment-394946629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41531&attempt_id=25a062d2-d6c0-4208-99ff-aa0d8ff5a17a)

The following builds were skipped because they don't evaluate on x86_64-darwin: powerstat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
