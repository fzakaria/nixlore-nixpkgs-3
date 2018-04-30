From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: 2.10.3 -> 2.10.4
Date: Mon, 30 Apr 2018 18:52:23 +0000
Message-ID: <39739.c385493759@nixpkgs.nixlore.dev>
In-Reply-To: <39739@nixpkgs.nixlore.dev>
References: <39739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39739#issuecomment-385493759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39739&attempt_id=69559ee6-0139-4107-91e7-70ca782d399f)

The following builds were skipped because they don't evaluate on x86_64-darwin: pqiv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
