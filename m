From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: 2.1.402 -> 2.1.403
Date: Sat, 27 Oct 2018 12:13:09 +0000
Message-ID: <48879.c433615240@nixpkgs.nixlore.dev>
In-Reply-To: <48879@nixpkgs.nixlore.dev>
References: <48879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48879#issuecomment-433615240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48879&attempt_id=1f6ed03b-f061-4bc6-9250-6cc8aa5c7a7d)

The following builds were skipped because they don't evaluate on aarch64-linux: dotnet-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
