From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaPlugins: 1.1.5 -> 1.1.6
Date: Wed, 11 Apr 2018 09:40:49 +0000
Message-ID: <38745.c380391849@nixpkgs.nixlore.dev>
In-Reply-To: <38745@nixpkgs.nixlore.dev>
References: <38745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38745#issuecomment-380391849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38745&attempt_id=6e55d7bc-baf9-42f6-85ed-dbca9984c41a)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaPlugins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
