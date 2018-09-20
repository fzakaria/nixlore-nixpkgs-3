From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.1 -> 2.4.2
Date: Thu, 20 Sep 2018 12:02:43 +0000
Message-ID: <46965.c423157644@nixpkgs.nixlore.dev>
In-Reply-To: <46965@nixpkgs.nixlore.dev>
References: <46965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46965#issuecomment-423157644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46965&attempt_id=12a491ef-e93a-468c-9709-f7920f2d514c)

The following builds were skipped because they don't evaluate on x86_64-darwin: smcroute

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
