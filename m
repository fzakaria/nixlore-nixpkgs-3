From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: 2018-08-16 -> 2018-11-01
Date: Sun, 04 Nov 2018 16:41:18 +0000
Message-ID: <49738.c435684976@nixpkgs.nixlore.dev>
In-Reply-To: <49738@nixpkgs.nixlore.dev>
References: <49738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49738#issuecomment-435684976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49738&attempt_id=94fd34c1-e15a-4895-8927-e2a0ca9ae345)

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
