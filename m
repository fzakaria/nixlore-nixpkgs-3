From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: 4.8.4 -> 4.8.8
Date: Sat, 10 Nov 2018 13:47:55 +0000
Message-ID: <50019.c437585005@nixpkgs.nixlore.dev>
In-Reply-To: <50019@nixpkgs.nixlore.dev>
References: <50019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50019#issuecomment-437585005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50019&attempt_id=6eb7d689-08a7-429c-ad9b-6696cc21136c)

The following builds were skipped because they don't evaluate on x86_64-darwin: opencpn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
