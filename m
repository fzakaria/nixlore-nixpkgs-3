From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newtonsoft.Json: 6.0.8 -> 11.0.2
Date: Fri, 14 Sep 2018 23:41:15 +0000
Message-ID: <46679.c421511169@nixpkgs.nixlore.dev>
In-Reply-To: <46679@nixpkgs.nixlore.dev>
References: <46679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46679#issuecomment-421511169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46679&attempt_id=ad2d42d5-1b52-4160-94bc-ab32995dd9a6)

The following builds were skipped because they don't evaluate on aarch64-linux: dotnetPackages.Paket, dotnetPackages.FSharpAutoComplete, gdata-sharp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
