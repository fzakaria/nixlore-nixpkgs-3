From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisoburn: 1.4.8 -> 1.5.0
Date: Wed, 03 Oct 2018 17:28:01 +0000
Message-ID: <47781.c426725095@nixpkgs.nixlore.dev>
In-Reply-To: <47781@nixpkgs.nixlore.dev>
References: <47781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47781#issuecomment-426725095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47781&attempt_id=e7a96335-9d5c-4e85-8d33-668631fe81d8)

The following builds were skipped because they don't evaluate on x86_64-darwin: libisoburn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
