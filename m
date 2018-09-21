From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.1 -> 0.2.80
Date: Fri, 21 Sep 2018 00:43:37 +0000
Message-ID: <47085.c423378157@nixpkgs.nixlore.dev>
In-Reply-To: <47085@nixpkgs.nixlore.dev>
References: <47085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47085#issuecomment-423378157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47085&attempt_id=1044115b-6c49-4d94-b92f-c0ec87da1ff7)

The following builds were skipped because they don't evaluate on x86_64-darwin: elisa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
