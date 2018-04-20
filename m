From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bonzomatic: init at 2018-03-29
Date: Fri, 20 Apr 2018 10:00:10 +0000
Message-ID: <39171.c383048667@nixpkgs.nixlore.dev>
In-Reply-To: <39171@nixpkgs.nixlore.dev>
References: <39171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39171#issuecomment-383048667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39171&attempt_id=f2740ed8-4b2c-4d78-a99e-e3f059fae064)

The following builds were skipped because they don't evaluate on aarch64-linux: bonzomatic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
