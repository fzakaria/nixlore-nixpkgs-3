From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.1.0 -> 1.2.0
Date: Mon, 19 Nov 2018 16:50:00 +0000
Message-ID: <50745.c439962064@nixpkgs.nixlore.dev>
In-Reply-To: <50745@nixpkgs.nixlore.dev>
References: <50745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50745#issuecomment-439962064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50745&attempt_id=45e356ee-0a6f-4a8d-b8c4-526d5e6c1a4a)

The following builds were skipped because they don't evaluate on aarch64-linux: hpx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
