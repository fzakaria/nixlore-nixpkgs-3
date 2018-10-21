From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Sun, 21 Oct 2018 07:16:20 +0000
Message-ID: <47987.c431645074@nixpkgs.nixlore.dev>
In-Reply-To: <47987@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#issuecomment-431645074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47987&attempt_id=9532fa24-57fc-4dc0-8e2c-9a78eabe0b89)

The following builds were skipped because they don't evaluate on x86_64-darwin: scribusUnstable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
