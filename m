From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity-ui: init at 0.1.1
Date: Sat, 05 May 2018 05:06:28 +0000
Message-ID: <39994.c386779852@nixpkgs.nixlore.dev>
In-Reply-To: <39994@nixpkgs.nixlore.dev>
References: <39994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39994#issuecomment-386779852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39994&attempt_id=a7d2979e-bf6e-4b51-8d06-6909b56735ee)

The following builds were skipped because they don't evaluate on x86_64-darwin: parity-ui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
