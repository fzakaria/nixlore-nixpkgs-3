From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.2.0.0 -> 9.2.1.0
Date: Fri, 09 Nov 2018 22:14:50 +0000
Message-ID: <50076.c437511679@nixpkgs.nixlore.dev>
In-Reply-To: <50076@nixpkgs.nixlore.dev>
References: <50076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50076#issuecomment-437511679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50076&attempt_id=f805cf8f-016d-45f4-af42-cc7dc67e470f)

The following builds were skipped because they don't evaluate on aarch64-linux: jruby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
