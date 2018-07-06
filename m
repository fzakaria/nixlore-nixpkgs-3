From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 4.1.1 -> 4.1.2
Date: Fri, 06 Jul 2018 14:42:35 +0000
Message-ID: <43117.c403054689@nixpkgs.nixlore.dev>
In-Reply-To: <43117@nixpkgs.nixlore.dev>
References: <43117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43117#issuecomment-403054689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43117&attempt_id=35a48e11-71df-4a8e-9cdc-1ca42374f836)

The following builds were skipped because they don't evaluate on x86_64-darwin: mattermost-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
