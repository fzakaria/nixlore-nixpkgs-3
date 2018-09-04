From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-{fresh,still}: upgrade and clean
Date: Tue, 04 Sep 2018 17:06:25 +0000
Message-ID: <46049.c418445040@nixpkgs.nixlore.dev>
In-Reply-To: <46049@nixpkgs.nixlore.dev>
References: <46049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46049#issuecomment-418445040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46049&attempt_id=9b943b71-07f8-4d51-8c65-3dffdb36aeeb)

The following builds were skipped because they don't evaluate on aarch64-linux: libreoffice-still, libreoffice-fresh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
