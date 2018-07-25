From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.15.1 -> 0.15.2
Date: Wed, 25 Jul 2018 16:18:26 +0000
Message-ID: <44094.c407812241@nixpkgs.nixlore.dev>
In-Reply-To: <44094@nixpkgs.nixlore.dev>
References: <44094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44094#issuecomment-407812241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44094&attempt_id=3586b185-f1ee-45a0-ba25-25f4438a8004)

The following builds were skipped because they don't evaluate on aarch64-linux: bazel

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
