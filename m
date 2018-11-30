From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 60.3.0 -> 60.3.2
Date: Fri, 30 Nov 2018 14:34:04 +0000
Message-ID: <51280.c443221285@nixpkgs.nixlore.dev>
In-Reply-To: <51280@nixpkgs.nixlore.dev>
References: <51280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51280#issuecomment-443221285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51280&attempt_id=710ddf68-ae86-4553-b469-da3c9ae8d3b2)

The following builds were skipped because they don't evaluate on x86_64-linux: thunderbird,, thunderbird-bin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
