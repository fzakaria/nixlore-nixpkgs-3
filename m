From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpscan: init at 3.4.0
Date: Sat, 24 Nov 2018 10:44:19 +0000
Message-ID: <50958.c441358716@nixpkgs.nixlore.dev>
In-Reply-To: <50958@nixpkgs.nixlore.dev>
References: <50958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50958#issuecomment-441358716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50958&attempt_id=3e8db7aa-e0b2-42a0-aaa1-13efd141b5b7)

The following builds were skipped because they don't evaluate on aarch64-linux: wpscan

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
