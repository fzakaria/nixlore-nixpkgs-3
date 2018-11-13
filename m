From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] welle-io: 1.0-rc2 -> 1.0
Date: Tue, 13 Nov 2018 22:44:09 +0000
Message-ID: <50332.c438467047@nixpkgs.nixlore.dev>
In-Reply-To: <50332@nixpkgs.nixlore.dev>
References: <50332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50332#issuecomment-438467047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50332&attempt_id=8aaa48db-5bf4-4044-8e7b-583d26e2ddb3)

The following builds were skipped because they don't evaluate on x86_64-darwin: welle-io

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
