From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 17:10:25 +0000
Message-ID: <47013.c423261320@nixpkgs.nixlore.dev>
In-Reply-To: <47013@nixpkgs.nixlore.dev>
References: <47013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47013#issuecomment-423261320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47013&attempt_id=d0d00704-c346-4b5f-b71a-83a1b8a5ad5e)

The following builds were skipped because they don't evaluate on x86_64-darwin: mediainfo-gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
