From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tini: 0.17.0 -> 0.18.0
Date: Thu, 26 Apr 2018 04:56:57 +0000
Message-ID: <39521.c384513031@nixpkgs.nixlore.dev>
In-Reply-To: <39521@nixpkgs.nixlore.dev>
References: <39521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39521#issuecomment-384513031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39521&attempt_id=911cceeb-0bc3-4a86-9d74-38b4f614b84b)

The following builds were skipped because they don't evaluate on x86_64-darwin: tini

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
