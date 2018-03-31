From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: 2.9 -> 2.10
Date: Sat, 31 Mar 2018 23:44:09 +0000
Message-ID: <38268.c377731449@nixpkgs.nixlore.dev>
In-Reply-To: <38268@nixpkgs.nixlore.dev>
References: <38268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38268#issuecomment-377731449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38268&attempt_id=88224567-bba4-4e09-b881-f8d7441dd799)

The following builds were skipped because they don't evaluate on x86_64-darwin: ansifilter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
