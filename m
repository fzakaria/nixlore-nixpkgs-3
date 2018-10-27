From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inboxer: 1.1.5 -> 1.2.1
Date: Sat, 27 Oct 2018 18:33:51 +0000
Message-ID: <49299.c433644658@nixpkgs.nixlore.dev>
In-Reply-To: <49299@nixpkgs.nixlore.dev>
References: <49299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49299#issuecomment-433644658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49299&attempt_id=0528a5da-7dcb-4fef-93a5-b9f52b667599)

The following builds were skipped because they don't evaluate on x86_64-darwin: inboxer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
