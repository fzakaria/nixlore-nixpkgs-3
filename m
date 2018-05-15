From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 1.26.1 -> 1.27.0
Date: Tue, 15 May 2018 18:46:58 +0000
Message-ID: <40563.c389273041@nixpkgs.nixlore.dev>
In-Reply-To: <40563@nixpkgs.nixlore.dev>
References: <40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40563#issuecomment-389273041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40563&attempt_id=77ab4a44-b292-4fee-b5b5-64a194b156e6)

The following builds were skipped because they don't evaluate on aarch64-linux: atom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
