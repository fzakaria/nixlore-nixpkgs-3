From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm7: update sanitizer patch to fix w/musl
Date: Mon, 24 Sep 2018 16:38:09 +0000
Message-ID: <47281.c424041337@nixpkgs.nixlore.dev>
In-Reply-To: <47281@nixpkgs.nixlore.dev>
References: <47281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47281#issuecomment-424041337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47281&attempt_id=f5b8d921-81a3-4d39-bc6d-57e9a6ebde8b)

The following builds were skipped because they don't evaluate on x86_64-darwin: libpfm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
