From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.10.1 -> 0.11.1
Date: Sat, 31 Mar 2018 20:09:16 +0000
Message-ID: <38254.c377719815@nixpkgs.nixlore.dev>
In-Reply-To: <38254@nixpkgs.nixlore.dev>
References: <38254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38254#issuecomment-377719815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38254&attempt_id=cb80b374-3fad-4565-99c8-b77b2715b367)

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
