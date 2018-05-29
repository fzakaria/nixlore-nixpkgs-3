From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] messenger-for-desktop: gnome2 cleanup
Date: Tue, 29 May 2018 19:40:16 +0000
Message-ID: <41160.c392916668@nixpkgs.nixlore.dev>
In-Reply-To: <41160@nixpkgs.nixlore.dev>
References: <41160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41160#issuecomment-392916668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41160&attempt_id=0487ccd8-601d-4e84-9440-a62dc0a23572)

The following builds were skipped because they don't evaluate on aarch64-linux: messenger-for-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
