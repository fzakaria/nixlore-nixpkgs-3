From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvs: build with CGAL 4.12
Date: Fri, 29 Jun 2018 02:31:45 +0000
Message-ID: <42590.c401229357@nixpkgs.nixlore.dev>
In-Reply-To: <42590@nixpkgs.nixlore.dev>
References: <42590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42590#issuecomment-401229357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42590&attempt_id=a7bf1601-ffef-4213-a3b2-b76d4c000d91)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmvs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
