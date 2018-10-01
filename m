From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flink: 1.6.0 -> 1.6.1
Date: Mon, 01 Oct 2018 18:34:37 +0000
Message-ID: <47606.c426015194@nixpkgs.nixlore.dev>
In-Reply-To: <47606@nixpkgs.nixlore.dev>
References: <47606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47606#issuecomment-426015194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47606&attempt_id=804e7c1e-da03-4f15-9155-0d3baeff6b5a)

The following builds were skipped because they don't evaluate on aarch64-linux: flink, flink_1_5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
