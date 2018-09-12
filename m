From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 4d5928e
Date: Wed, 12 Sep 2018 18:12:48 +0000
Message-ID: <46509.c420746036@nixpkgs.nixlore.dev>
In-Reply-To: <46509@nixpkgs.nixlore.dev>
References: <46509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46509#issuecomment-420746036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46509&attempt_id=f922f9fb-bd0d-42d9-8191-9b245526dd62)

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
