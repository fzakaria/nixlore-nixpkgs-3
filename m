From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.0.4 -> 6.1.0
Date: Wed, 10 Oct 2018 20:51:26 +0000
Message-ID: <48130.c428727189@nixpkgs.nixlore.dev>
In-Reply-To: <48130@nixpkgs.nixlore.dev>
References: <48130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48130#issuecomment-428727189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48130&attempt_id=ebc59689-c8c7-401e-a0c1-2a3a18574b9b)

The following builds were skipped because they don't evaluate on x86_64-darwin: powershell

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
