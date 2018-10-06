From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb galera: 25.3.23 -> 25.3.24
Date: Sat, 06 Oct 2018 13:58:16 +0000
Message-ID: <47905.c427575891@nixpkgs.nixlore.dev>
In-Reply-To: <47905@nixpkgs.nixlore.dev>
References: <47905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47905#issuecomment-427575891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47905&attempt_id=4d2b8658-fd69-43ed-8ce0-a46ef6e99b12)

The following builds were skipped because they don't evaluate on x86_64-darwin: mariadb.galera

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
