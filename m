From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: 2.5.3a -> 2.6.0c
Date: Tue, 15 May 2018 13:01:08 +0000
Message-ID: <40518.c389157877@nixpkgs.nixlore.dev>
In-Reply-To: <40518@nixpkgs.nixlore.dev>
References: <40518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40518#issuecomment-389157877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40518&attempt_id=72409376-0af7-4c8b-9a34-56c5564bc42c)

The following builds were skipped because they don't evaluate on x86_64-darwin: star

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
