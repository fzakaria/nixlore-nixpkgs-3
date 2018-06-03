From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.2p1 -> 6.0.3p1
Date: Sun, 03 Jun 2018 23:11:33 +0000
Message-ID: <41434.c394199368@nixpkgs.nixlore.dev>
In-Reply-To: <41434@nixpkgs.nixlore.dev>
References: <41434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41434#issuecomment-394199368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41434&attempt_id=4690d7fe-aa05-4a7c-860e-1f4ea4a46232)

The following builds were skipped because they don't evaluate on x86_64-darwin: opensmtpd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
