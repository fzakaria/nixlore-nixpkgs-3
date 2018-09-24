From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shades-of-gray-theme: init at 1.1.1
Date: Mon, 24 Sep 2018 16:25:23 +0000
Message-ID: <47280.c424036977@nixpkgs.nixlore.dev>
In-Reply-To: <47280@nixpkgs.nixlore.dev>
References: <47280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47280#issuecomment-424036977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47280&attempt_id=ea7b6671-4ef3-460c-b310-990b1cc4af14)

The following builds were skipped because they don't evaluate on x86_64-darwin: shades-of-gray-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
