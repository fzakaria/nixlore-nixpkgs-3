From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update version 16.5.439
Date: Sat, 05 May 2018 05:05:41 +0000
Message-ID: <39993.c386779824@nixpkgs.nixlore.dev>
In-Reply-To: <39993@nixpkgs.nixlore.dev>
References: <39993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39993#issuecomment-386779824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39993&attempt_id=913ca3fc-83f4-45a2-aaa0-3939277fca0c)

The following builds were skipped because they don't evaluate on aarch64-linux: houdini

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
