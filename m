From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.0.0 -> 1.1.1
Date: Thu, 28 Jun 2018 11:04:15 +0000
Message-ID: <42682.c400998104@nixpkgs.nixlore.dev>
In-Reply-To: <42682@nixpkgs.nixlore.dev>
References: <42682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42682#issuecomment-400998104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42682&attempt_id=d83853c6-9487-4e60-bdf8-f95717d747c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: dwm-status

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
