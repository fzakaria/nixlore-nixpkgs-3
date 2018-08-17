From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: 8.1 -> 8.2
Date: Fri, 17 Aug 2018 03:16:11 +0000
Message-ID: <45173.c413745920@nixpkgs.nixlore.dev>
In-Reply-To: <45173@nixpkgs.nixlore.dev>
References: <45173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45173#issuecomment-413745920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45173&attempt_id=f9b14d92-394b-4d9d-a548-9bac2363e398)

The following builds were skipped because they don't evaluate on x86_64-darwin: octopus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
