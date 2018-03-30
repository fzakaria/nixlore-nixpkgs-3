From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idnkit: 1.0 -> 2.3
Date: Fri, 30 Mar 2018 02:27:59 +0000
Message-ID: <38092.c377428009@nixpkgs.nixlore.dev>
In-Reply-To: <38092@nixpkgs.nixlore.dev>
References: <38092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38092#issuecomment-377428009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38092&attempt_id=b1a5fbd3-8fa2-415d-a183-1431f493cb00)

The following builds were skipped because they don't evaluate on x86_64-darwin: idnkit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
