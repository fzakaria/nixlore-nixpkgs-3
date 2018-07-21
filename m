From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: init at 0.2.2
Date: Sat, 21 Jul 2018 17:45:31 +0000
Message-ID: <43909.c406812346@nixpkgs.nixlore.dev>
In-Reply-To: <43909@nixpkgs.nixlore.dev>
References: <43909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43909#issuecomment-406812346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43909&attempt_id=594a4a8b-bf98-48ca-b7c0-12c0102770d8)

The following builds were skipped because they don't evaluate on x86_64-linux: nvtop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
