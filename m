From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: fix reference to libreoffice
Date: Thu, 04 Oct 2018 05:54:05 +0000
Message-ID: <47847.c426893840@nixpkgs.nixlore.dev>
In-Reply-To: <47847@nixpkgs.nixlore.dev>
References: <47847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47847#issuecomment-426893840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47847&attempt_id=e84a000b-0b80-4df0-9995-90856e40a377)

The following builds were skipped because they don't evaluate on aarch64-linux: unoconv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
