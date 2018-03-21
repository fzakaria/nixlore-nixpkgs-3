From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineLib: 1.2.6 -> 1.2.9
Date: Wed, 21 Mar 2018 15:11:38 +0000
Message-ID: <37573.c374972690@nixpkgs.nixlore.dev>
In-Reply-To: <37573@nixpkgs.nixlore.dev>
References: <37573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37573#issuecomment-374972690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37573&attempt_id=13f5dbe0-1f27-490d-8b40-bc4af44e72d8)

The following builds were skipped because they don't evaluate on x86_64-darwin: xineLib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
