From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome4: 1.5.5 -> 1.5.10
Date: Sun, 18 Nov 2018 20:10:45 +0000
Message-ID: <50547.c439721827@nixpkgs.nixlore.dev>
In-Reply-To: <50547@nixpkgs.nixlore.dev>
References: <50547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50547#issuecomment-439721827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50547&attempt_id=0ac48e5c-f38c-4f0c-b6f3-25b178f49c7d)

The following builds were skipped because they don't evaluate on aarch64-linux: tome4

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
