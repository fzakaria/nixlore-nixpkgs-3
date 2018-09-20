From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb: 3.2.2 -> 3.2.9
Date: Thu, 20 Sep 2018 06:45:36 +0000
Message-ID: <46937.c423059957@nixpkgs.nixlore.dev>
In-Reply-To: <46937@nixpkgs.nixlore.dev>
References: <46937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46937#issuecomment-423059957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46937&attempt_id=c12e9aaf-dcb5-464f-a2be-7fbc83ad6058)

The following builds were skipped because they don't evaluate on x86_64-darwin: woeusb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
