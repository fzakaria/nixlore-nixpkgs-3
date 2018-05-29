From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper: gnome2 cleanup
Date: Tue, 29 May 2018 19:32:00 +0000
Message-ID: <41170.c392913354@nixpkgs.nixlore.dev>
In-Reply-To: <41170@nixpkgs.nixlore.dev>
References: <41170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41170#issuecomment-392913354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41170&attempt_id=3f53c5bc-4c72-459e-9940-0ceb45cb20d8)

The following builds were skipped because they don't evaluate on x86_64-darwin: hyper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
