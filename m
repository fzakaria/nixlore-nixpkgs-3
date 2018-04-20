From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.3 -> 4.6.4
Date: Fri, 20 Apr 2018 19:51:11 +0000
Message-ID: <39278.c383203995@nixpkgs.nixlore.dev>
In-Reply-To: <39278@nixpkgs.nixlore.dev>
References: <39278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39278#issuecomment-383203995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39278&attempt_id=bb8cf4d6-fffe-4253-8358-7c1d9e223e61)

The following builds were skipped because they don't evaluate on x86_64-darwin: mod_wsgi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
