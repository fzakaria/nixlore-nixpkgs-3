From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.4.1 -> 5.5.2
Date: Fri, 20 Jul 2018 07:12:04 +0000
Message-ID: <43786.c406509999@nixpkgs.nixlore.dev>
In-Reply-To: <43786@nixpkgs.nixlore.dev>
References: <43786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43786#issuecomment-406509999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43786&attempt_id=1999b1b0-0ac0-4c02-9309-6b1c590438b5)

The following builds were skipped because they don't evaluate on x86_64-darwin: paraview

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
