From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweep-visualizer: ffmpeg library clash fix
Date: Mon, 30 Apr 2018 20:31:28 +0000
Message-ID: <39320.c385519532@nixpkgs.nixlore.dev>
In-Reply-To: <39320@nixpkgs.nixlore.dev>
References: <39320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39320#issuecomment-385519532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39320&attempt_id=ce156a9d-b5e7-4fb2-8303-6dde02db8ef9)

The following builds were skipped because they don't evaluate on x86_64-linux: sweep-visualizer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
