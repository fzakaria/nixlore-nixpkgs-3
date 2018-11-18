From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.6.1 -> 2.8
Date: Sun, 18 Nov 2018 10:59:29 +0000
Message-ID: <50574.c439684012@nixpkgs.nixlore.dev>
In-Reply-To: <50574@nixpkgs.nixlore.dev>
References: <50574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50574#issuecomment-439684012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50574&attempt_id=b69334d7-f3cb-471a-9488-6f8ae30f13e3)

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
