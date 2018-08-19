From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.0 -> 6.5.1
Date: Sun, 19 Aug 2018 22:12:53 +0000
Message-ID: <45258.c414159660@nixpkgs.nixlore.dev>
In-Reply-To: <45258@nixpkgs.nixlore.dev>
References: <45258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45258#issuecomment-414159660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45258&attempt_id=b6dff17b-8d92-4507-874e-8b9a9e66d3fe)

The following builds were skipped because they don't evaluate on x86_64-darwin: yarp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
