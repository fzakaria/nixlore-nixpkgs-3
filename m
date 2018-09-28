From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: 1.0.0 -> 1.1.0
Date: Fri, 28 Sep 2018 17:58:53 +0000
Message-ID: <47463.c425517674@nixpkgs.nixlore.dev>
In-Reply-To: <47463@nixpkgs.nixlore.dev>
References: <47463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47463#issuecomment-425517674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47463&attempt_id=f2249f7f-270a-4137-9936-14ab1e974dfc)

The following builds were skipped because they don't evaluate on aarch64-linux: delve

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
