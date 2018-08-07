From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: g3.4.1 -> g3.5.0
Date: Tue, 07 Aug 2018 19:25:44 +0000
Message-ID: <44590.c411172955@nixpkgs.nixlore.dev>
In-Reply-To: <44590@nixpkgs.nixlore.dev>
References: <44590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44590#issuecomment-411172955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44590&attempt_id=f9a6159e-b65b-48b9-aad7-be67f4d1c7a7)

The following builds were skipped because they don't evaluate on x86_64-darwin: gzdoom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
