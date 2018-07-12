From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.2 -> 0.2.0
Date: Thu, 12 Jul 2018 05:20:39 +0000
Message-ID: <43386.c404392560@nixpkgs.nixlore.dev>
In-Reply-To: <43386@nixpkgs.nixlore.dev>
References: <43386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43386#issuecomment-404392560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43386&attempt_id=9fbd7992-26ba-4d08-a8db-7d00063ae3a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: openrct2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
