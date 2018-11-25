From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: add tkinter as matplotlib backend
Date: Sun, 25 Nov 2018 16:37:16 +0000
Message-ID: <51032.c441453641@nixpkgs.nixlore.dev>
In-Reply-To: <51032@nixpkgs.nixlore.dev>
References: <51032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51032#issuecomment-441453641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51032&attempt_id=bc14b9d0-1f1b-4c62-bee1-ab82cc6d6b9f)

The following builds were skipped because they don't evaluate on x86_64-darwin: sage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
