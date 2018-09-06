From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 4.6.1 -> 4.7
Date: Thu, 06 Sep 2018 18:08:11 +0000
Message-ID: <46174.c419189504@nixpkgs.nixlore.dev>
In-Reply-To: <46174@nixpkgs.nixlore.dev>
References: <46174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46174#issuecomment-419189504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46174&attempt_id=dee60b29-8362-449a-a697-0aed2aca9b94)

The following builds were skipped because they don't evaluate on x86_64-darwin: tortoisehg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
