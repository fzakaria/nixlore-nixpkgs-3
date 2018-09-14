From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newtonsoft.Json: 6.0.8 -> 11.0.2
Date: Fri, 14 Sep 2018 23:41:38 +0000
Message-ID: <46679.c421511241@nixpkgs.nixlore.dev>
In-Reply-To: <46679@nixpkgs.nixlore.dev>
References: <46679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46679#issuecomment-421511241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46679&attempt_id=529cddbc-ffb2-4fe8-b61a-f62d31d0f9ab)

The following builds were skipped because they don't evaluate on x86_64-darwin: dotnetPackages.Paket, dotnetPackages.FSharpAutoComplete, gdata-sharp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
