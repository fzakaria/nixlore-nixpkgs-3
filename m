From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: 1.38.4 -> 1.38.6
Date: Mon, 08 Oct 2018 18:33:39 +0000
Message-ID: <47779.c427936461@nixpkgs.nixlore.dev>
In-Reply-To: <47779@nixpkgs.nixlore.dev>
References: <47779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47779#issuecomment-427936461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47779&attempt_id=d18970a6-bc45-41b5-85b0-91ca7839908d)

The following builds were skipped because they don't evaluate on x86_64-darwin: libguestfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
