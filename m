From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyemu: init at 2018-09-23
Date: Mon, 08 Oct 2018 17:41:17 +0000
Message-ID: <47960.c427920318@nixpkgs.nixlore.dev>
In-Reply-To: <47960@nixpkgs.nixlore.dev>
References: <47960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47960#issuecomment-427920318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47960&attempt_id=24109432-ebcc-4037-8088-b5f0f6ec9571)

The following builds were skipped because they don't evaluate on x86_64-darwin: tinyemu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
