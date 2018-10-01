From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2018.10 -> 1.2018.11
Date: Mon, 01 Oct 2018 09:33:44 +0000
Message-ID: <47587.c425845599@nixpkgs.nixlore.dev>
In-Reply-To: <47587@nixpkgs.nixlore.dev>
References: <47587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47587#issuecomment-425845599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47587&attempt_id=7c45c05d-559d-40a3-b988-cfb6b25e8077)

The following builds were skipped because they don't evaluate on aarch64-linux: plantuml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
