From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.12.6 -> 2.12.8
Date: Tue, 10 Apr 2018 06:47:00 +0000
Message-ID: <38663.c379992317@nixpkgs.nixlore.dev>
In-Reply-To: <38663@nixpkgs.nixlore.dev>
References: <38663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38663#issuecomment-379992317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38663&attempt_id=08de3924-91fd-4f66-8ad4-8fb6be0b895a)

The following builds were skipped because they don't evaluate on x86_64-darwin: texstudio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
