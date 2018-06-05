From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.1 -> 3.0.3
Date: Tue, 05 Jun 2018 22:24:22 +0000
Message-ID: <41483.c394879874@nixpkgs.nixlore.dev>
In-Reply-To: <41483@nixpkgs.nixlore.dev>
References: <41483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41483#issuecomment-394879874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41483&attempt_id=1e5a3a5a-5eeb-4f07-86d8-ff662b97d91c)

The following builds were skipped because they don't evaluate on x86_64-darwin: vlc, vlc_qt5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
