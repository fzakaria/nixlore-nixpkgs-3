From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.4 -> 5.1.5
Date: Mon, 13 Aug 2018 02:08:37 +0000
Message-ID: <44958.c412391243@nixpkgs.nixlore.dev>
In-Reply-To: <44958@nixpkgs.nixlore.dev>
References: <44958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44958#issuecomment-412391243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44958&attempt_id=4e2bfb3b-f649-471d-81bc-f273c802db43)

The following builds were skipped because they don't evaluate on x86_64-darwin: dbeaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
