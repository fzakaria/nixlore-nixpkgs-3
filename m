From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] axis2: 1.6.4 -> 1.7.9
Date: Tue, 20 Nov 2018 20:12:23 +0000
Message-ID: <50805.c440413912@nixpkgs.nixlore.dev>
In-Reply-To: <50805@nixpkgs.nixlore.dev>
References: <50805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50805#issuecomment-440413912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50805&attempt_id=07b59aaa-6564-42c2-b616-e7c893476831)

The following builds were skipped because they don't evaluate on aarch64-linux: DisnixWebService

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
