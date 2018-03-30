From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: 3.22.6 -> 3.22.7
Date: Fri, 30 Mar 2018 19:09:01 +0000
Message-ID: <37801.c377599144@nixpkgs.nixlore.dev>
In-Reply-To: <37801@nixpkgs.nixlore.dev>
References: <37801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37801#issuecomment-377599144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37801&attempt_id=286de921-5a1d-44da-af7a-f9293303efb2)

The following builds were skipped because they don't evaluate on x86_64-darwin: greybird

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
