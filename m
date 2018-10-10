From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] nixos/emby: use the dataDir option
Date: Wed, 10 Oct 2018 20:51:27 +0000
Message-ID: <48150.c428727193@nixpkgs.nixlore.dev>
In-Reply-To: <48150@nixpkgs.nixlore.dev>
References: <48150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48150#issuecomment-428727193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48150&attempt_id=89ed340f-5df1-4c80-be3d-ac91497f2517)

The following builds were skipped because they don't evaluate on aarch64-linux: emby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
