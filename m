From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.55 -> 9.56
Date: Sat, 31 Mar 2018 15:12:58 +0000
Message-ID: <38232.c377699846@nixpkgs.nixlore.dev>
In-Reply-To: <38232@nixpkgs.nixlore.dev>
References: <38232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38232#issuecomment-377699846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38232&attempt_id=ce481319-5b1a-408b-b901-47d0d253db41)

The following builds were skipped because they don't evaluate on x86_64-darwin: hdparm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
