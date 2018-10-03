From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duc: 1.4.3 -> 1.4.4
Date: Wed, 03 Oct 2018 22:29:08 +0000
Message-ID: <47824.c426824953@nixpkgs.nixlore.dev>
In-Reply-To: <47824@nixpkgs.nixlore.dev>
References: <47824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47824#issuecomment-426824953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47824&attempt_id=0c9095fc-d082-4d73-92ef-311df5b86a83)

The following builds were skipped because they don't evaluate on x86_64-darwin: duc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
