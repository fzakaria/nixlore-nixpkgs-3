From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxhkd: 0.5.8 -> 0.5.9
Date: Thu, 29 Mar 2018 16:50:33 +0000
Message-ID: <38052.c377299422@nixpkgs.nixlore.dev>
In-Reply-To: <38052@nixpkgs.nixlore.dev>
References: <38052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38052#issuecomment-377299422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38052&attempt_id=a3714dcb-14ef-47a8-bf42-14e8af5fe0c9)

The following builds were skipped because they don't evaluate on x86_64-darwin: sxhkd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
