From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: init at 0.9.514
Date: Sat, 16 Jun 2018 02:03:12 +0000
Message-ID: <42083.c397778983@nixpkgs.nixlore.dev>
In-Reply-To: <42083@nixpkgs.nixlore.dev>
References: <42083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42083#issuecomment-397778983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42083&attempt_id=8a30e1ab-f6bf-44e2-b3aa-3b2b9a86b639)

The following builds were skipped because they don't evaluate on x86_64-darwin: lollypop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
