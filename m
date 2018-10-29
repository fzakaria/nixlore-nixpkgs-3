From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Mon, 29 Oct 2018 19:20:27 +0000
Message-ID: <49347.c434044542@nixpkgs.nixlore.dev>
In-Reply-To: <49347@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#issuecomment-434044542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49347&attempt_id=ce1bf5fd-bc58-452a-b62e-144f57fec2bb)

The following builds were skipped because they don't evaluate on x86_64-darwin: easysnap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
