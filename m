From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 2.0.12 -> 2.0.14
Date: Tue, 26 Jun 2018 19:32:42 +0000
Message-ID: <42627.c400435399@nixpkgs.nixlore.dev>
In-Reply-To: <42627@nixpkgs.nixlore.dev>
References: <42627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42627#issuecomment-400435399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42627&attempt_id=167abc66-a2b4-4c1b-8cf8-4f47d4d3aab9)

The following builds were skipped because they don't evaluate on x86_64-darwin: trezord

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
