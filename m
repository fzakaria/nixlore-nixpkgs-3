From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtomcrypt: 1.18.1 -> 1.18.2
Date: Sun, 08 Jul 2018 22:04:56 +0000
Message-ID: <42993.c403320852@nixpkgs.nixlore.dev>
In-Reply-To: <42993@nixpkgs.nixlore.dev>
References: <42993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42993#issuecomment-403320852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42993&attempt_id=69ec356b-3c33-4d5e-9655-b0ab97a8ce33)

The following builds were skipped because they don't evaluate on x86_64-darwin: bitkeeper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
