From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.30.2 -> 0.31.0
Date: Tue, 25 Sep 2018 14:02:59 +0000
Message-ID: <47319.c424355962@nixpkgs.nixlore.dev>
In-Reply-To: <47319@nixpkgs.nixlore.dev>
References: <47319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47319#issuecomment-424355962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47319&attempt_id=e220b4ab-8150-4b3d-a560-f40028c0dc69)

The following builds were skipped because they don't evaluate on x86_64-darwin: cadvisor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
