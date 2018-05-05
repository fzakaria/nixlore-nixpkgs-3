From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-ecard: init at 1.2.4
Date: Sat, 05 May 2018 05:08:41 +0000
Message-ID: <39714.c386779955@nixpkgs.nixlore.dev>
In-Reply-To: <39714@nixpkgs.nixlore.dev>
References: <39714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39714#issuecomment-386779955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39714&attempt_id=fb82934e-41d7-49ec-9f2e-ccb0a4c2cffd)

The following builds were skipped because they don't evaluate on x86_64-darwin: open-ecard

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
