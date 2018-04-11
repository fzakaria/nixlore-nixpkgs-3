From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.4.0 -> 2.5.0
Date: Wed, 11 Apr 2018 10:09:12 +0000
Message-ID: <38753.c380399955@nixpkgs.nixlore.dev>
In-Reply-To: <38753@nixpkgs.nixlore.dev>
References: <38753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38753#issuecomment-380399955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38753&attempt_id=c327a2af-49ad-4df8-baec-5d96524c2e1b)

The following builds were skipped because they don't evaluate on x86_64-darwin: radare2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
