From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver: 2.40 -> 2.41
Date: Wed, 22 Aug 2018 10:30:55 +0000
Message-ID: <44793.c414987568@nixpkgs.nixlore.dev>
In-Reply-To: <44793@nixpkgs.nixlore.dev>
References: <44793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44793#issuecomment-414987568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44793&attempt_id=fa92414c-1552-4d18-8d7f-0563c4fad57d)

The following builds were skipped because they don't evaluate on aarch64-linux: chromedriver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
