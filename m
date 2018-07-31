From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.381 -> 1.9.0.391
Date: Tue, 31 Jul 2018 09:51:45 +0000
Message-ID: <44240.c409163696@nixpkgs.nixlore.dev>
In-Reply-To: <44240@nixpkgs.nixlore.dev>
References: <44240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44240#issuecomment-409163696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44240&attempt_id=d71ee1cd-2d9c-4d54-9dc8-6de750a0a10d)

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
