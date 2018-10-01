From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Mon, 01 Oct 2018 16:49:13 +0000
Message-ID: <47448.c425979602@nixpkgs.nixlore.dev>
In-Reply-To: <47448@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#issuecomment-425979602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47448&attempt_id=ce20fb91-1892-46d1-b36c-ef43a58856c8)

The following builds were skipped because they don't evaluate on aarch64-linux: bazel-watcher

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
