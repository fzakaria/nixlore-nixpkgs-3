From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: 1.4.0 -> 1.5.1
Date: Thu, 17 May 2018 14:29:25 +0000
Message-ID: <40673.c389886696@nixpkgs.nixlore.dev>
In-Reply-To: <40673@nixpkgs.nixlore.dev>
References: <40673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40673#issuecomment-389886696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40673&attempt_id=8e5eb1fd-4dcc-42c1-979b-3a04be53a2e5)

The following builds were skipped because they don't evaluate on aarch64-linux: git-ftp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
