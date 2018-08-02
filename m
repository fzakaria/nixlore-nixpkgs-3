From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trellis: init 2018.08.01
Date: Thu, 02 Aug 2018 07:52:21 +0000
Message-ID: <44328.c409839096@nixpkgs.nixlore.dev>
In-Reply-To: <44328@nixpkgs.nixlore.dev>
References: <44328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44328#issuecomment-409839096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44328&attempt_id=15cd806d-2960-43fa-b44e-e8274aad5710)

The following builds were skipped because they don't evaluate on x86_64-darwin: trellis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
