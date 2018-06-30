From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.tracker update
Date: Sat, 30 Jun 2018 00:54:38 +0000
Message-ID: <42797.c401506268@nixpkgs.nixlore.dev>
In-Reply-To: <42797@nixpkgs.nixlore.dev>
References: <42797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42797#issuecomment-401506268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42797&attempt_id=1e17590d-bda8-4a31-b4e2-2766ecf2dfd6)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.tracker, gnome3.tracker-miners

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
