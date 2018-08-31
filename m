From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 17.2.5 -> 17.2.7
Date: Fri, 31 Aug 2018 05:56:43 +0000
Message-ID: <45846.c417560044@nixpkgs.nixlore.dev>
In-Reply-To: <45846@nixpkgs.nixlore.dev>
References: <45846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45846#issuecomment-417560044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45846&attempt_id=e6aaf2bb-67fd-4ed4-b0ed-2c373b6597cf)

The following builds were skipped because they don't evaluate on x86_64-darwin: bareos

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
