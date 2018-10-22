From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] nixos/emby: use the dataDir option
Date: Mon, 22 Oct 2018 18:54:58 +0000
Message-ID: <48150.c431936450@nixpkgs.nixlore.dev>
In-Reply-To: <48150@nixpkgs.nixlore.dev>
References: <48150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48150#issuecomment-431936450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48150&attempt_id=7589d540-0671-4a59-b05d-6f7af1ad9900)

The following builds were skipped because they don't evaluate on x86_64-darwin: emby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
