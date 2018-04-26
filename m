From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.23.6 -> 0.30.1
Date: Thu, 26 Apr 2018 08:28:31 +0000
Message-ID: <39530.c384557382@nixpkgs.nixlore.dev>
In-Reply-To: <39530@nixpkgs.nixlore.dev>
References: <39530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39530#issuecomment-384557382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39530&attempt_id=5657a2b8-fa1f-40e5-b3d4-bc3f943dd8f4)

The following builds were skipped because they don't evaluate on x86_64-darwin: nwjs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
