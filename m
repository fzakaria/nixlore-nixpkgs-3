From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.2.3 -> 1.4.4
Date: Thu, 14 Jun 2018 16:10:34 +0000
Message-ID: <42025.c397350761@nixpkgs.nixlore.dev>
In-Reply-To: <42025@nixpkgs.nixlore.dev>
References: <42025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42025#issuecomment-397350761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42025&attempt_id=c7a5b32a-a1b4-4a4b-a740-866f6440ff30)

The following builds were skipped because they don't evaluate on x86_64-darwin: conan

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
