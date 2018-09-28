From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: 2.1.401 -> 2.1.402
Date: Fri, 28 Sep 2018 17:58:47 +0000
Message-ID: <47469.c425517655@nixpkgs.nixlore.dev>
In-Reply-To: <47469@nixpkgs.nixlore.dev>
References: <47469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47469#issuecomment-425517655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47469&attempt_id=453b5fe5-34b9-495f-91f3-ebc6606e0441)

The following builds were skipped because they don't evaluate on x86_64-darwin: dotnet-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
