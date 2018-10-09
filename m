From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 1.11.1 -> 2.0.2
Date: Tue, 09 Oct 2018 22:03:59 +0000
Message-ID: <48105.c428368901@nixpkgs.nixlore.dev>
In-Reply-To: <48105@nixpkgs.nixlore.dev>
References: <48105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48105#issuecomment-428368901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48105&attempt_id=78514363-2e54-4741-8b95-e048c6382094)

The following builds were skipped because they don't evaluate on x86_64-darwin: slurm, hpx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
