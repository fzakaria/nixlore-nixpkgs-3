From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: 2.3.2 -> 2.4.0
Date: Tue, 07 Aug 2018 22:58:16 +0000
Message-ID: <44642.c411229185@nixpkgs.nixlore.dev>
In-Reply-To: <44642@nixpkgs.nixlore.dev>
References: <44642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44642#issuecomment-411229185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44642&attempt_id=6f3455b7-4ece-4a6c-bdde-2fd44f5b25ca)

The following builds were skipped because they don't evaluate on x86_64-darwin: qstopmotion

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
