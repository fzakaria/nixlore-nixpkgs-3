From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add u2f support
Date: Mon, 25 Jun 2018 10:37:09 +0000
Message-ID: <42547.c399907953@nixpkgs.nixlore.dev>
In-Reply-To: <42547@nixpkgs.nixlore.dev>
References: <42547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42547#issuecomment-399907953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42547&attempt_id=1e9ff50a-9df4-4a05-b0de-b73c50ad41b4)

The following builds were skipped because they don't evaluate on x86_64-darwin: firefox-wrapper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
