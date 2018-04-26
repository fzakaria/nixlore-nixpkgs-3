From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.9 -> 1.1.10
Date: Thu, 26 Apr 2018 08:39:38 +0000
Message-ID: <39532.c384560645@nixpkgs.nixlore.dev>
In-Reply-To: <39532@nixpkgs.nixlore.dev>
References: <39532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39532#issuecomment-384560645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39532&attempt_id=6c24ad2e-f538-4820-8d7f-91cc76430606)

The following builds were skipped because they don't evaluate on x86_64-darwin: packagekit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
