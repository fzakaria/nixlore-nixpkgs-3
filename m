From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add missing include for gettimeofday, fix w/musl
Date: Sat, 31 Mar 2018 05:42:58 +0000
Message-ID: <38177.c377668194@nixpkgs.nixlore.dev>
In-Reply-To: <38177@nixpkgs.nixlore.dev>
References: <38177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38177#issuecomment-377668194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38177&attempt_id=74492d70-ee79-40af-ba63-e645c0b0f927)

The following builds were skipped because they don't evaluate on x86_64-darwin: sddm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
