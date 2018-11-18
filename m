From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.6.1 -> 2.8
Date: Sun, 18 Nov 2018 11:32:22 +0000
Message-ID: <50574.c439685851@nixpkgs.nixlore.dev>
In-Reply-To: <50574@nixpkgs.nixlore.dev>
References: <50574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50574#issuecomment-439685851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50574&attempt_id=7531d172-1fa0-4466-898d-899fb532774f)

The following builds were skipped because they don't evaluate on x86_64-darwin: rednotebook

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
