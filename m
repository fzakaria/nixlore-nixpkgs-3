From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.375 -> 1.9.0.381
Date: Mon, 14 May 2018 10:25:21 +0000
Message-ID: <40477.c388770078@nixpkgs.nixlore.dev>
In-Reply-To: <40477@nixpkgs.nixlore.dev>
References: <40477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40477#issuecomment-388770078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40477&attempt_id=ca8296d1-9e00-44d0-8c3f-931fd21cb3b0)

The following builds were skipped because they don't evaluate on aarch64-linux: clojure

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
