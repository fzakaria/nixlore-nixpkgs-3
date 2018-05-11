From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal: 0.7.0 -> 0.8.0
Date: Fri, 11 May 2018 07:24:53 +0000
Message-ID: <40320.c388283608@nixpkgs.nixlore.dev>
In-Reply-To: <40320@nixpkgs.nixlore.dev>
References: <40320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40320#issuecomment-388283608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40320&attempt_id=55793a1a-2f72-4e25-acaf-8a9a1ac3fdec)

The following builds were skipped because they don't evaluate on x86_64-darwin: remarshal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
