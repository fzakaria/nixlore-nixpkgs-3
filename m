From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl-lib: fix broken startup script
Date: Tue, 30 Oct 2018 15:10:44 +0000
Message-ID: <49185.c434340042@nixpkgs.nixlore.dev>
In-Reply-To: <49185@nixpkgs.nixlore.dev>
References: <49185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49185#issuecomment-434340042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49185&attempt_id=479ddd44-5105-4bc4-931c-082b37f1ed9a)

The following builds were skipped because they don't evaluate on x86_64-darwin: virtualgl, bumblebee

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
