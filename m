From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claws-mail: 3.16.0 -> 3.17.0
Date: Fri, 24 Aug 2018 18:29:20 +0000
Message-ID: <45600.c415843972@nixpkgs.nixlore.dev>
In-Reply-To: <45600@nixpkgs.nixlore.dev>
References: <45600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45600#issuecomment-415843972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45600&attempt_id=2121fa1a-0b85-4554-91a0-70351e224851)

The following builds were skipped because they don't evaluate on x86_64-darwin: claws-mail

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
