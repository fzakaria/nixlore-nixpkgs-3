From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 4.1.1 -> 4.1.2
Date: Fri, 06 Jul 2018 14:43:28 +0000
Message-ID: <43117.c403054956@nixpkgs.nixlore.dev>
In-Reply-To: <43117@nixpkgs.nixlore.dev>
References: <43117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43117#issuecomment-403054956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43117&attempt_id=b2f24423-8438-4116-a9d1-bd3422851b05)

The following builds were skipped because they don't evaluate on aarch64-linux: mattermost-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
