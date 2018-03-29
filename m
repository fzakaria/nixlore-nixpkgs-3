From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.3 -> 17.11.5
Date: Thu, 29 Mar 2018 16:34:52 +0000
Message-ID: <38051.c377294758@nixpkgs.nixlore.dev>
In-Reply-To: <38051@nixpkgs.nixlore.dev>
References: <38051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38051#issuecomment-377294758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38051&attempt_id=f78355cc-dd1a-4d69-b504-9fd97d73fb86)

The following builds were skipped because they don't evaluate on x86_64-darwin: slurm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
