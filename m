From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cura: 3.2.1 -> 3.3.1
Date: Sun, 10 Jun 2018 10:19:07 +0000
Message-ID: <41623.c396037616@nixpkgs.nixlore.dev>
In-Reply-To: <41623@nixpkgs.nixlore.dev>
References: <41623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41623#issuecomment-396037616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41623&attempt_id=6c6cdd72-d576-4f4f-a90f-bdbcf113b72a)

The following builds were skipped because they don't evaluate on x86_64-darwin: python3.pkgs.libarcus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
