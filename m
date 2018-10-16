From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 1.0.0 -> 1.0.1
Date: Tue, 16 Oct 2018 05:34:40 +0000
Message-ID: <48514.c430106697@nixpkgs.nixlore.dev>
In-Reply-To: <48514@nixpkgs.nixlore.dev>
References: <48514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48514#issuecomment-430106697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48514&attempt_id=29681b90-78fb-4741-9b01-4f4b9fee2a68)

The following builds were skipped because they don't evaluate on x86_64-darwin: flatpak-builder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
