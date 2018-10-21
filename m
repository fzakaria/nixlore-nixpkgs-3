From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matcha: 2018-10-12 -> 2018-10-21
Date: Sun, 21 Oct 2018 16:45:07 +0000
Message-ID: <48786.c431684169@nixpkgs.nixlore.dev>
In-Reply-To: <48786@nixpkgs.nixlore.dev>
References: <48786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48786#issuecomment-431684169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48786&attempt_id=7612bd1f-fac2-4f84-8cfc-a24ece5b5766)

The following builds were skipped because they don't evaluate on x86_64-darwin: matcha

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
