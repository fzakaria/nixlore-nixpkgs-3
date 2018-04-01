From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Sun, 01 Apr 2018 20:42:32 +0000
Message-ID: <37722.c377815276@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-377815276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37722&attempt_id=2a9f9063-676a-4291-b334-196ef221fb0a)

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk10

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
