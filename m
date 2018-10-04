From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskell: init at 1.3.2
Date: Thu, 04 Oct 2018 13:21:18 +0000
Message-ID: <47866.c427015998@nixpkgs.nixlore.dev>
In-Reply-To: <47866@nixpkgs.nixlore.dev>
References: <47866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47866#issuecomment-427015998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47866&attempt_id=8ff5147f-1ba4-409e-97d5-68dbb8ea0de0)

The following builds were skipped because they don't evaluate on aarch64-linux: taskell

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
