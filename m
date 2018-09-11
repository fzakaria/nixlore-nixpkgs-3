From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: 1.1.2 -> 1.2.0
Date: Tue, 11 Sep 2018 09:14:12 +0000
Message-ID: <46492.c420204802@nixpkgs.nixlore.dev>
In-Reply-To: <46492@nixpkgs.nixlore.dev>
References: <46492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46492#issuecomment-420204802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46492&attempt_id=4e453a21-2bea-4e99-b2cb-996440a5c939)

The following builds were skipped because they don't evaluate on aarch64-linux: ammonite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
