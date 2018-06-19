From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnotifystat: 0.02.00 -> 0.02.01
Date: Tue, 19 Jun 2018 21:04:29 +0000
Message-ID: <42271.c398545298@nixpkgs.nixlore.dev>
In-Reply-To: <42271@nixpkgs.nixlore.dev>
References: <42271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42271#issuecomment-398545298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42271&attempt_id=8647769d-cdc9-49bd-8b36-b0f6aa8de1b6)

The following builds were skipped because they don't evaluate on x86_64-darwin: fnotifystat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
