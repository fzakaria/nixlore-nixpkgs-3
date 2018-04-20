From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.0 -> 2.6.1
Date: Fri, 20 Apr 2018 11:26:28 +0000
Message-ID: <39222.c383067298@nixpkgs.nixlore.dev>
In-Reply-To: <39222@nixpkgs.nixlore.dev>
References: <39222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39222#issuecomment-383067298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39222&attempt_id=c4b5dff5-08ab-4dfa-baf8-94cc7f3f039a)

The following builds were skipped because they don't evaluate on aarch64-linux: jbake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
