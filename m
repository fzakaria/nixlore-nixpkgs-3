From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eli: init at 4.8.1
Date: Mon, 16 Apr 2018 01:31:02 +0000
Message-ID: <38907.c381455808@nixpkgs.nixlore.dev>
In-Reply-To: <38907@nixpkgs.nixlore.dev>
References: <38907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38907#issuecomment-381455808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38907&attempt_id=624778b1-798d-4f6c-b26b-cc4d52e4d371)

The following builds were skipped because they don't evaluate on x86_64-darwin: eli

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
