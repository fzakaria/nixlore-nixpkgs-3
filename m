From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpreplay: 4.2.6 -> 4.3.0
Date: Sun, 18 Nov 2018 06:54:21 +0000
Message-ID: <50545.c439672079@nixpkgs.nixlore.dev>
In-Reply-To: <50545@nixpkgs.nixlore.dev>
References: <50545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50545#issuecomment-439672079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50545&attempt_id=0e8e8768-2c60-47bc-a43f-f65471d46d66)

The following builds were skipped because they don't evaluate on x86_64-darwin: tcpreplay

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
