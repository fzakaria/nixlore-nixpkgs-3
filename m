From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3fs: 1.83 -> 1.84
Date: Wed, 11 Jul 2018 12:22:36 +0000
Message-ID: <43345.c404149743@nixpkgs.nixlore.dev>
In-Reply-To: <43345@nixpkgs.nixlore.dev>
References: <43345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43345#issuecomment-404149743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43345&attempt_id=10e3a6e4-a1a5-4e96-9b8d-814c92d6715c)

The following builds were skipped because they don't evaluate on x86_64-darwin: s3fs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
