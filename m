From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: 1.6.19 -> 1.6.20
Date: Sat, 31 Mar 2018 17:34:09 +0000
Message-ID: <38239.c377709876@nixpkgs.nixlore.dev>
In-Reply-To: <38239@nixpkgs.nixlore.dev>
References: <38239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38239#issuecomment-377709876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38239&attempt_id=cc3538a2-2780-4d86-b5a4-b2a2d1541a8c)

The following builds were skipped because they don't evaluate on x86_64-darwin: freeswitch

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
