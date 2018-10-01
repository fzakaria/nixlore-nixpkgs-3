From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifdnfc: init at 2016-03-01
Date: Mon, 01 Oct 2018 22:38:39 +0000
Message-ID: <47625.c426087573@nixpkgs.nixlore.dev>
In-Reply-To: <47625@nixpkgs.nixlore.dev>
References: <47625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47625#issuecomment-426087573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47625&attempt_id=66b26cbb-0615-4e44-802c-13bd70a44474)

The following builds were skipped because they don't evaluate on x86_64-darwin: ifdnfc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
