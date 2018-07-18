From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: clean and fix up
Date: Wed, 18 Jul 2018 22:28:05 +0000
Message-ID: <43774.c406093979@nixpkgs.nixlore.dev>
In-Reply-To: <43774@nixpkgs.nixlore.dev>
References: <43774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43774#issuecomment-406093979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43774&attempt_id=bc1589fc-9821-42f9-aa6d-a8fe4a1622df)

The following builds were skipped because they don't evaluate on aarch64-linux: minecraft

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
