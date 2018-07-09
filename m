From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Mon, 09 Jul 2018 12:27:03 +0000
Message-ID: <43018.c403461568@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403461568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43018&attempt_id=75ac31b6-7168-458f-888d-c687e75406e5)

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
