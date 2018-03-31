From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.2 -> 2.4.5
Date: Sat, 31 Mar 2018 03:13:35 +0000
Message-ID: <38163.c377661694@nixpkgs.nixlore.dev>
In-Reply-To: <38163@nixpkgs.nixlore.dev>
References: <38163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38163#issuecomment-377661694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38163&attempt_id=d2bbf7f6-94e2-4eb9-bde9-2ade3c9f363d)

The following builds were skipped because they don't evaluate on x86_64-darwin: singularity

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
