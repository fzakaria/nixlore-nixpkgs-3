From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop gnome3.gconf
Date: Tue, 10 Jul 2018 10:12:15 +0000
Message-ID: <43268.c403772250@nixpkgs.nixlore.dev>
In-Reply-To: <43268@nixpkgs.nixlore.dev>
References: <43268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43268#issuecomment-403772250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43268&attempt_id=3dfc5d79-f6f4-45a1-8f9c-804871907edb)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome2.GConf

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
