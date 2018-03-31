From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.02.00 -> 18.03.00
Date: Sat, 31 Mar 2018 17:09:38 +0000
Message-ID: <38238.c377708206@nixpkgs.nixlore.dev>
In-Reply-To: <38238@nixpkgs.nixlore.dev>
References: <38238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38238#issuecomment-377708206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38238&attempt_id=4da42d03-cd4a-43bc-9a60-bfc74a552ebe)

The following builds were skipped because they don't evaluate on x86_64-darwin: fwts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
