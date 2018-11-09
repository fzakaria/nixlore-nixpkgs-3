From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20181011 -> 20181101
Date: Fri, 09 Nov 2018 13:50:32 +0000
Message-ID: <50021.c437365012@nixpkgs.nixlore.dev>
In-Reply-To: <50021@nixpkgs.nixlore.dev>
References: <50021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50021#issuecomment-437365012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50021&attempt_id=8316c3c7-970e-4611-9dd2-ac272e25a64e)

The following builds were skipped because they don't evaluate on x86_64-darwin: osinfo-db

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
