From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.4.29 -> 1.4.30
Date: Tue, 25 Sep 2018 15:02:32 +0000
Message-ID: <47332.c424380470@nixpkgs.nixlore.dev>
In-Reply-To: <47332@nixpkgs.nixlore.dev>
References: <47332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47332#issuecomment-424380470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47332&attempt_id=ba0c66fa-fc16-429a-a35d-9e934df6dbb9)

The following builds were skipped because they don't evaluate on x86_64-darwin: ccid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
