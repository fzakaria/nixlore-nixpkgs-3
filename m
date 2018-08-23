From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: update to 2018-08-16
Date: Thu, 23 Aug 2018 13:36:35 +0000
Message-ID: <45499.c415416420@nixpkgs.nixlore.dev>
In-Reply-To: <45499@nixpkgs.nixlore.dev>
References: <45499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45499#issuecomment-415416420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45499&attempt_id=36d0f916-d907-4b8e-8437-b754cb4848b8)

The following builds were skipped because they don't evaluate on aarch64-linux: bazel-deps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
