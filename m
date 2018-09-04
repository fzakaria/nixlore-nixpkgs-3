From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-{fresh,still}: upgrade and clean
Date: Tue, 04 Sep 2018 17:06:22 +0000
Message-ID: <46049.c418445028@nixpkgs.nixlore.dev>
In-Reply-To: <46049@nixpkgs.nixlore.dev>
References: <46049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46049#issuecomment-418445028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46049&attempt_id=dd5da0b6-59e9-4635-b57d-3d3b6b6379af)

The following builds were skipped because they don't evaluate on x86_64-darwin: libreoffice-still, libreoffice-fresh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
