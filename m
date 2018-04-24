From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various GNOME updates
Date: Tue, 24 Apr 2018 11:28:55 +0000
Message-ID: <39402.c383897467@nixpkgs.nixlore.dev>
In-Reply-To: <39402@nixpkgs.nixlore.dev>
References: <39402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39402#issuecomment-383897467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39402&attempt_id=36e9b579-0621-48e9-ad48-2741e3e09b23)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.epiphany, gnome3.sushi, libhttpseverywhere, orca

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
