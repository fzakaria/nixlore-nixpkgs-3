From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bonzomatic: init at 2018-03-29
Date: Fri, 20 Apr 2018 09:59:35 +0000
Message-ID: <39171.c383048512@nixpkgs.nixlore.dev>
In-Reply-To: <39171@nixpkgs.nixlore.dev>
References: <39171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39171#issuecomment-383048512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39171&attempt_id=ab44fee1-6008-45c8-8915-b86933339828)

The following builds were skipped because they don't evaluate on x86_64-linux: bonzomatic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
