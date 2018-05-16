From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: init at 1.13.1
Date: Wed, 16 May 2018 19:38:25 +0000
Message-ID: <40199.c389640650@nixpkgs.nixlore.dev>
In-Reply-To: <40199@nixpkgs.nixlore.dev>
References: <40199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40199#issuecomment-389640650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40199&attempt_id=a94cab4c-62fb-44c9-96a1-ef7fa42e94bc)

The following builds were skipped because they don't evaluate on x86_64-darwin: mongodb-compass

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
