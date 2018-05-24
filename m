From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: 0.10.7 -> 0.11.1
Date: Thu, 24 May 2018 15:52:32 +0000
Message-ID: <41027.c391765751@nixpkgs.nixlore.dev>
In-Reply-To: <41027@nixpkgs.nixlore.dev>
References: <41027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41027#issuecomment-391765751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41027&attempt_id=c61ada7e-0393-48f9-80ef-ed12020df54a)

The following builds were skipped because they don't evaluate on x86_64-darwin: qtile

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
