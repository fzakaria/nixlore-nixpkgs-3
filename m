From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: 2018-03-10 -> 2018-08-22
Date: Mon, 15 Oct 2018 17:37:53 +0000
Message-ID: <48472.c429945574@nixpkgs.nixlore.dev>
In-Reply-To: <48472@nixpkgs.nixlore.dev>
References: <48472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48472#issuecomment-429945574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48472&attempt_id=e24bf1c5-1f84-4e67-882b-0720c740363d)

The following builds were skipped because they don't evaluate on x86_64-darwin: lkl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
