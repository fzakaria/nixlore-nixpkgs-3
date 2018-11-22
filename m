From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing3: update the hash of the reference
Date: Thu, 22 Nov 2018 00:59:37 +0000
Message-ID: <50638.c440873001@nixpkgs.nixlore.dev>
In-Reply-To: <50638@nixpkgs.nixlore.dev>
References: <50638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50638#issuecomment-440873001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50638&attempt_id=5181c4d9-b21f-48f5-afbf-687acb3693b7)

The following builds were skipped because they don't evaluate on x86_64-linux: processing3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
