From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtmacextras: include cf-private on darwin
Date: Sat, 17 Nov 2018 21:12:26 +0000
Message-ID: <50524.c439648002@nixpkgs.nixlore.dev>
In-Reply-To: <50524@nixpkgs.nixlore.dev>
References: <50524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50524#issuecomment-439648002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50524&attempt_id=99375310-01cb-429b-8105-b0198e43faf7)

The following builds were skipped because they don't evaluate on aarch64-linux: qt5.qtmacextras

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
