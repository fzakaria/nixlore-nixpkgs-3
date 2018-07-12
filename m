From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: don't wrap, shouldn't be needed (and might be wrong)
Date: Thu, 12 Jul 2018 18:24:29 +0000
Message-ID: <43425.c404605664@nixpkgs.nixlore.dev>
In-Reply-To: <43425@nixpkgs.nixlore.dev>
References: <43425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43425#issuecomment-404605664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43425&attempt_id=cbf612ef-2f3f-4c4a-9a4f-23c2fc14f339)

The following builds were skipped because they don't evaluate on x86_64-darwin: radare2-cutter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
