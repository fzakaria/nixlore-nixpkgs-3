From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.3.4 -> 4.4.0
Date: Sun, 24 Jun 2018 03:40:08 +0000
Message-ID: <42478.c399726601@nixpkgs.nixlore.dev>
In-Reply-To: <42478@nixpkgs.nixlore.dev>
References: <42478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42478#issuecomment-399726601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42478&attempt_id=3a6fa157-ed7a-48d7-95c8-70c30b8aabb3)

The following builds were skipped because they don't evaluate on x86_64-darwin: nagios

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
