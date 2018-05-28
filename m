From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: gnome2 cleanup
Date: Mon, 28 May 2018 10:08:20 +0000
Message-ID: <41157.c392483203@nixpkgs.nixlore.dev>
In-Reply-To: <41157@nixpkgs.nixlore.dev>
References: <41157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41157#issuecomment-392483203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41157&attempt_id=c589b50c-497e-4651-bd1a-f947e04fdf7c)

The following builds were skipped because they don't evaluate on aarch64-linux: franz

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
