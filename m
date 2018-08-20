From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.3 -> 6.2.4
Date: Mon, 20 Aug 2018 15:07:15 +0000
Message-ID: <45148.c414350355@nixpkgs.nixlore.dev>
In-Reply-To: <45148@nixpkgs.nixlore.dev>
References: <45148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45148#issuecomment-414350355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45148&attempt_id=5c62834b-b6b0-4e1c-86fc-65d65bdbcf80)

The following builds were skipped because they don't evaluate on x86_64-darwin: seafile-client, seafile-shared

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
