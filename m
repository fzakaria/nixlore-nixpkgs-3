From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.5 -> 17.11.6
Date: Thu, 17 May 2018 17:28:43 +0000
Message-ID: <40638.c389946058@nixpkgs.nixlore.dev>
In-Reply-To: <40638@nixpkgs.nixlore.dev>
References: <40638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40638#issuecomment-389946058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40638&attempt_id=fae5b783-9442-415a-a2eb-dbee83488bce)

The following builds were skipped because they don't evaluate on x86_64-darwin: python2Packages.pyslurm, python3Packages.pyslurm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
